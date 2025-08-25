import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_accounting/dialogs/loading_dialog.dart';
import 'package:simple_accounting/dialogs/message_dialog.dart';
import 'package:simple_accounting/pages/home_page.dart';
import 'package:simple_accounting/providers/registration_page_providers.dart';
import 'package:simple_accounting/firebase_services/authServices.dart';
import 'package:simple_accounting/utils/helpers.dart';
import 'package:simple_accounting/utils/validators.dart';
import 'package:simple_accounting/widgets/form_field.dart';
import 'package:simple_accounting/widgets/text_btn.dart';

class RegistrationPage extends ConsumerWidget {
  RegistrationPage({super.key, required this.organizationName});
  final TextEditingController organizationName;
  final emailId = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final _registrationFormKey = GlobalKey<FormState>();
  final String emailExistMessage =
      "This Email is Already Registered. Choose Forgot password if you want to recover your password or use new email for a new Registration. Please note that you can create only one account against a single purchase.";

  //=======For Handling User Registration==========
  Future<void> _handleRegistration(BuildContext context) async {
    final email = emailId.text;
    final pass = password.text;
    final auth = AuthService();
    showLoadingDialog(context, 'Please wait...');
    final result = await auth.createUser(email, pass);
    if (!context.mounted) return;
    Navigator.pop(context);
    _handleRegistrationResult(context, result);
  }

  //=========For Handling the Resgistration result in Ui==============
  void _handleRegistrationResult(BuildContext context, AuthResult? result) {
    if (result?.user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    } else {
      switch (result?.error) {
        case "email-already-in-use":
          showMessageDialog(context, emailExistMessage);
          break;
        case "weak-password":
          showMessageDialog(context, "Password is too weak.");
          break;
        default:
          showtoast("Request Failed");
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidePassword = ref.watch(hidePasswordAtRegProvider);
    final hideConfirmPassword = ref.watch(hideConfirmPasswordProvider);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff19191F),
        body: Form(
          key: _registrationFormKey,
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //============Company Logo==================
                  Image.asset(
                    'assets/images/company_logo.png',
                    height: 160,
                    width: 230,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                  SizedBox(height: 14),

                  Padding(
                    padding: EdgeInsetsGeometry.only(bottom: 10),
                    child: Text(
                      'Create your company',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  //============Text Field For Orgnaization Name==========================
                  CustomFormField(
                    controller: organizationName,
                    hintText: 'Organisation Name',
                    obscureText: false,
                    prefixIcon: Icon(
                      Icons.business,
                      color: Color(0xff718297),
                      size: 25,
                    ),
                    validator: organizationNameValidator,
                  ),
                  //===================Email ID Field on Registration==========================
                  CustomFormField(
                    controller: emailId,
                    hintText: 'Email Id',
                    obscureText: false,
                    prefixIcon: Icon(
                      Icons.mail,
                      color: Color(0xffCBCFD7),
                      size: 25,
                    ),
                    validator: emailValidator,
                  ),
                  //=======================Password Field on Registration====================
                  CustomFormField(
                    controller: password,
                    hintText: 'Password',
                    obscureText: hidePassword,
                    prefixIcon: Icon(
                      Icons.lock,
                      color: Color(0xffCBCFD7),
                      size: 25,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        ref.read(hidePasswordAtRegProvider.notifier).state =
                            !hidePassword;
                      },
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.white,
                      ),
                    ),
                    validator: passwordValidator,
                  ),
                  //=======================Confirm Password Field on Registration====================
                  CustomFormField(
                    controller: confirmPassword,
                    hintText: 'Confirm Password',
                    obscureText: hideConfirmPassword,
                    prefixIcon: Icon(
                      Icons.lock_open,
                      color: Color(0xffCBCFD7),
                      size: 25,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        ref.read(hideConfirmPasswordProvider.notifier).state =
                            !hideConfirmPassword;
                      },
                      icon: Icon(
                        hideConfirmPassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.white,
                      ),
                    ),
                    validator: (value) {
                      return confirmPasswordValidator(value, password.text);
                    },
                  ),
                  // to Adjust space between password field and SignUp button
                  SizedBox(height: 15),
                  //====================SignUp Button==========================
                  ElevatedButton(
                    onPressed: () async {
                      if (_registrationFormKey.currentState!.validate()) {
                        final hasInternet = await isInternetConnected();
                        if (!hasInternet) {
                          showtoast(
                            'Please check your internet connection and try again',
                          );
                          return;
                        }
                        if (!context.mounted) return;
                        _handleRegistration(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff57637A),
                      minimumSize: Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                    child: Text(
                      'SIGN UP',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 20),
                  //==================Switch Back to Sign_Up Page Btn===========================
                  Text_Button(
                    simpleText: 'Already have an account?  ',
                    simpleTextColor: Color(0xff8B9DBD),
                    richText: 'Login',
                    richTextColor: Color(0xff2096F3),
                    callback: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
