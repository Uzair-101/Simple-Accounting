//user profile page
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_accounting/dialogs/signature_dialog.dart';
import 'package:simple_accounting/providers/user_profile_page_providers.dart';
import 'package:simple_accounting/utils/helpers.dart';
import 'package:simple_accounting/widgets/app_bar.dart';
import 'package:simple_accounting/widgets/custom_textField.dart';
import 'package:simple_accounting/widgets/cutom_bottom_button.dart';

class UserProfilePage extends ConsumerWidget {
  UserProfilePage({super.key});
  final organisationNameController = TextEditingController();
  final personNameController = TextEditingController();
  final addressController = TextEditingController();
  final taxIdController = TextEditingController();
  final emailIdcontroller = TextEditingController();
  final contactNoController = TextEditingController();
  final websiteLinkController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logo = ref.watch(logoProvider);
    final signature = ref.watch(signatureProvider);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff19191F),
        appBar: CustomAppBar(title: 'Organisation', showBackButton: true),

        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 56,
                color: Color(0xff717C90),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //==============Post AppBar Box=========================
                      Text(
                        'User Name',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'uzair.appstree@gmail.com',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              //==========Add Logo Box=======================
              SizedBox(
                height: 180,
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    logo == null
                        ? Text(
                            'ADD LOGO',
                            style: TextStyle(color: Colors.white),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.memory(logo, fit: BoxFit.contain),
                          ),
                    //==============Icon Button to Remove Logo=================
                    Positioned(
                      left: 15,
                      bottom: 10,
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Color(0xff57637A),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: IconButton(
                          onPressed: () {
                            ref.read(logoProvider.notifier).state = null;
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 23,
                          ),
                        ),
                      ),
                    ),
                    //==============Icon Button to Add Logo=================
                    Positioned(
                      right: 15,
                      bottom: 10,
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Color(0xff57637A),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: IconButton(
                          onPressed: () async {
                            final pickedImage = await pickImage(ref);
                            if (pickedImage != null) {
                              ref.read(logoProvider.notifier).state =
                                  pickedImage;
                            }
                          },
                          icon: Icon(Icons.add, color: Colors.white, size: 23),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              //============Text Fields==================================
              CustomTextfield(
                fieldName: 'Organisation Name',
                hintText: 'Organisation Name',
                controller: organisationNameController,
              ),
              Divider(thickness: 0.1, height: 0.1),
              CustomTextfield(
                fieldName: 'Person Name',
                hintText: 'Person Name',
                controller: personNameController,
              ),
              Divider(thickness: 0.1, height: 0.1),
              CustomTextfield(
                fieldName: 'Address',
                hintText: 'Address',
                controller: addressController,
              ),
              Divider(thickness: 0.1, height: 0.1),
              CustomTextfield(
                fieldName: 'TAX ID',
                hintText: 'TAX ID',
                controller: taxIdController,
              ),
              Divider(thickness: 0.1, height: 0.1),
              CustomTextfield(
                fieldName: 'Email Id',
                hintText: 'Email Id',
                controller: emailIdcontroller,
              ),
              Divider(thickness: 0.1, height: 0.1),
              CustomTextfield(
                fieldName: 'Contact No.',
                hintText: 'Contact No.',
                controller: contactNoController,
              ),
              Divider(thickness: 0.1, height: 0.1),
              CustomTextfield(
                fieldName: 'Website Link',
                hintText: 'Website Link',
                controller: websiteLinkController,
              ),
              //================Add Signature Box=====================
              SizedBox(
                height: 170,
                width: double.infinity,
                child: Center(
                  child: signature != null
                      ? Image.memory(signature, fit: BoxFit.contain)
                      : Text(
                          'ADD SIGNATURE',
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
              //=======Add Signature or Remove Signature Container===============
              Container(
                color: Color(0xff363643),
                height: 70,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //============Delete Signature Button============
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Color(0xff57637A),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: IconButton(
                          onPressed: () async {
                            ref.read(signatureProvider.notifier).state = null;
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 23,
                          ),
                        ),
                      ),
                      //=========Centeral Add Signature Text==================
                      Text(
                        'ADD SIGNATURE',
                        style: TextStyle(color: Color(0xff8B9DBD)),
                      ),
                      //============Add Signature Button==================
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Color(0xff57637A),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: IconButton(
                          onPressed: () async {
                            showSignatureDialog(context, ref);
                          },
                          icon: Icon(Icons.add, color: Colors.white, size: 23),
                        ),
                      ),
                      //=================================
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        //==========Sticky Buttons at the Bottom==============
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Color(0xff4D5B75), width: 1),
              bottom: BorderSide(color: Color(0xff4D5B75), width: 1),
            ),
          ),
          child: Column(
            // important! keeps column only as tall as buttons
            mainAxisSize: MainAxisSize.min,
            children: [
              CutomBottomButton(
                text: 'Save',
                textcolor: Colors.blue,
                onPressed: () {
                  Navigator.pop(context);
                  showtoast('Record Updated');
                  //store in database logic will come under this
                },
              ),
              Divider(thickness: 0.1, height: 0.1),
              CutomBottomButton(
                text: 'Cancel',
                textcolor: Colors.red,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
