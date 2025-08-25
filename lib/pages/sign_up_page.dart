import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_accounting/dialogs/forgot_password_dialog.dart';
import 'package:simple_accounting/dialogs/loading_dialog.dart';
import 'package:simple_accounting/pages/home_page.dart';
import 'package:simple_accounting/pages/registration_page.dart';
import 'package:simple_accounting/pages/settings_page.dart';
import 'package:simple_accounting/providers/sign_up_page_providers.dart';
import 'package:simple_accounting/firebase_services/authServices.dart';
import 'package:simple_accounting/utils/helpers.dart';
import 'package:simple_accounting/utils/validators.dart';
import 'package:simple_accounting/widgets/form_field.dart';
import 'package:simple_accounting/widgets/icon_btn.dart';
import 'package:simple_accounting/widgets/text_btn.dart';

class SignUpPage extends ConsumerWidget {
  SignUpPage({super.key});
  final _loginFormKey = GlobalKey<FormState>();
  final _organizationNameFormKey = GlobalKey<FormState>();
  final organizationName = TextEditingController();
  final emailId = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();

  //===========For Handling User Login via Email or Password===========
  Future<void> _handleLogin(BuildContext context) async {
    final email = emailId.text.trim();
    final pass = password.text.trim();
    showLoadingDialog(context, 'Please wait...');
    final result = await auth.loginUser(email, pass);
    if (!context.mounted) return;
    Navigator.pop(context);
    _handleLoginResult(context, result);
  }

  //============For Handling Login Result in UI=====================
  void _handleLoginResult(BuildContext context, AuthResult? result) {
    if (result?.user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      if (result?.error == 'user-not-found' ||
          result?.error == 'wrong-password' ||
          result?.error == 'invalid-credential') {
        showtoast('Invalid email id or password');
      } else {
        showtoast('Request Failed');
      }
    }
  }

  //===============For Handling forgot Password=====================
  Future<void> _handleForgotPassword(BuildContext context, String email) async {
    final result = await auth.resetPassword(email);
    if (!context.mounted) return;
    Navigator.pop(context);
    if (result?.error != null) {
      showtoast('Request Failed');
    } else {
      showtoast('Reset link sent to your email.');
    }
  }

  //================For Handling Google SignIn========================
  Future<void> _handleGoogleSignIn(BuildContext context) async {
    showLoadingDialog(context, 'Please wait...');
    final result = await auth.signInWithGoogle();
    if (!context.mounted) return;
    Navigator.pop(context);
    if (result?.user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLogin = ref.watch(isLoginProvider);
    final hidePassword = ref.watch(hidePasswordProvider);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff19191F),
        body: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingsPage()),
                    );
                  },
                  child: Text('Settings'),
                ),
                //============Company Logo==================
                Image.asset(
                  'assets/images/company_logo.png',
                  height: 160,
                  width: 230,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
                SingleChildScrollView(
                  child: isLogin
                      ? Form(
                          key: _loginFormKey,
                          child: Column(
                            children: [
                              //===================Email ID Field on Login==========================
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

                              //=======================Password Field on Login====================
                              CustomFormField(
                                controller: password,
                                hintText: 'Password',
                                obscureText: hidePassword,
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    ref
                                            .read(hidePasswordProvider.notifier)
                                            .state =
                                        !hidePassword;
                                  },
                                  icon: Icon(
                                    hidePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.white,
                                  ),
                                ),
                                prefixIcon: Icon(
                                  Icons.lock,
                                  color: Color(0xffCBCFD7),
                                  size: 25,
                                ),
                                validator: passwordValidator,
                              ),

                              // to Adjust space between password field and login button
                              SizedBox(height: 15),
                              //====================Login Button==========================
                              ElevatedButton(
                                onPressed: () async {
                                  if (_loginFormKey.currentState!.validate()) {
                                    final hasInternet =
                                        await isInternetConnected();
                                    if (!hasInternet) {
                                      showtoast(
                                        'Please check your internet connection and try again.',
                                      );
                                      return;
                                    }
                                    if (!context.mounted) return;
                                    _handleLogin(context);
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
                                  'LOGIN',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              //================Forgot Password button==================
                              TextButton(
                                onPressed: () async {
                                  //Check Internet Connectivity
                                  final hasInternet =
                                      await isInternetConnected();
                                  if (!hasInternet) {
                                    showtoast(
                                      'Please check your internet connection and try again',
                                    );
                                    return;
                                  }

                                  //Show Dilog box for taking email ID
                                  if (!context.mounted) return;
                                  final email = await forgotPasswordDialogBox(
                                    context,
                                  );

                                  //Handling Forgot Password
                                  if (email != null) {
                                    if (!context.mounted) return;
                                    _handleForgotPassword(context, email);
                                  }
                                },
                                child: Text(
                                  'I forgot my password',
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                              //=========Divider on Login fields=================
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      thickness: 0.2,
                                      endIndent: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    'Or',
                                    style: TextStyle(color: Color(0xffCBCFD7)),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      thickness: 0.2,
                                      indent: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              //==============Google Sign In Button =========================
                              Padding(
                                padding: EdgeInsetsGeometry.symmetric(
                                  vertical: 10,
                                ),
                                child: Icon_Button(
                                  buttonName: 'Sign in with Google',
                                  bgColor: Color(0xffF44336),
                                  containerColor: Color(0xffD32F2F),
                                  imagePath: 'assets/icons/google_icon.png',
                                  callback: () async {
                                    print('insider');
                                    await auth.signInWithGoogle();
                                  },
                                ),
                              ),
                              //================Switch Login to Register Fields===================
                              Text_Button(
                                simpleText: 'Dont have account? ',
                                simpleTextColor: Color(0xff8B9DBD),
                                richText: 'Register',
                                richTextColor: Color(0xff2096F3),
                                callback: () {
                                  ref.read(isLoginProvider.notifier).state =
                                      !isLogin;
                                },
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            SizedBox(height: 14),

                            Padding(
                              padding: EdgeInsetsGeometry.only(bottom: 10),
                              child: Text(
                                'Create your company',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),

                            //============Text Field For Orgnaization Name==========================
                            Padding(
                              padding: EdgeInsetsGeometry.only(bottom: 15),
                              child: Form(
                                key: _organizationNameFormKey,
                                child: CustomFormField(
                                  controller: organizationName,
                                  hintText: 'Organization Name',
                                  containerColor: Color(0xff1A3449),
                                  obscureText: false,
                                  prefixIcon: Icon(
                                    Icons.business,
                                    color: Color(0xff718297),
                                    size: 25,
                                  ),
                                  validator: organizationNameValidator,
                                ),
                              ),
                            ),

                            //============Sign in With Google Button=====================
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Icon_Button(
                                buttonName: 'Sign in with Google',
                                bgColor: Color(0xffF44336),
                                containerColor: Color(0xffD32F2F),
                                imagePath: 'assets/icons/google_icon.png',
                                callback: () async {
                                  if (_organizationNameFormKey.currentState!
                                      .validate()) {
                                    //check Internet Connection
                                    final hasInternet =
                                        await isInternetConnected();
                                    if (!hasInternet) {
                                      showtoast(
                                        'Please check your internet connection and try again',
                                      );
                                      return;
                                    }
                                    if (!context.mounted) return;
                                    _handleGoogleSignIn(context);
                                  }
                                },
                              ),
                            ),

                            //============Register with Email Button=====================
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Icon_Button(
                                buttonName: 'Register with Email',
                                bgColor: Color(0xff2196F3),
                                containerColor: Color(0xff0277BD),
                                imagePath: 'assets/icons/mail_icon.png',
                                callback: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => RegistrationPage(
                                        organizationName: organizationName,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                            //============Skip Registration Button=====================
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Icon_Button(
                                buttonName: 'Skip Registration',
                                bgColor: Color(0xff3b5998),
                                containerColor: Color(0xff34508B),
                                imagePath: 'assets/icons/forwardArrow_icon.png',
                                callback: () {},
                              ),
                            ),
                            //================Switch SignUp to Login Fields===============================
                            Text_Button(
                              simpleText: 'Already have an account?  ',
                              simpleTextColor: Color(0xff8B9DBD),
                              richText: 'Login',
                              richTextColor: Color(0xff2096F3),
                              callback: () {
                                ref.read(isLoginProvider.notifier).state =
                                    !isLogin;
                              },
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
