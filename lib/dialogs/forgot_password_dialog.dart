import 'package:flutter/material.dart';
import 'package:simple_accounting/dialogs/loading_dialog.dart';
import 'package:simple_accounting/utils/helpers.dart';
import 'package:simple_accounting/utils/validators.dart';

Future<String?> forgotPasswordDialogBox(BuildContext context) {
  final emailid = TextEditingController();
  final result = showDialog<String>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Color(0xff363643),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xff1A3449),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(5),
                topRight: Radius.circular(5),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 10, top: 12, bottom: 12),
              child: Text(
                'Forgot Password',
                style: TextStyle(color: Color(0xff8A9EBD), fontSize: 18),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 15, left: 15, right: 15),
            child: Text(
              "Please enter your registered email address. We will mail you a Password reset link.",
              style: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(height: 10),

          TextField(
            controller: emailid,
            cursorColor: Colors.blue,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff48484B)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff48484B)),
              ),
              errorBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff48484B)),
              ),
              focusedErrorBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff48484B)),
              ),

              contentPadding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 12,
              ),
              label: Text(
                'Please enter E-mail address',
                style: TextStyle(color: Color(0xff8B9DBD), fontSize: 18),
              ),
            ),
          ),

          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(right: 10),
                    child: Text(
                      'CANCEL',
                      style: TextStyle(color: Color(0xff8B9DBD)),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    //Validate Email
                    final error = emailValidator(emailid.text);
                    if (error != null) {
                      showtoast(error);
                      return;
                    }

                    //Check Internet Connectivity
                    final hasIntenet = await isInternetConnected();
                    if (!hasIntenet) {
                      showtoast(
                        'Please check your internet connection and try again.',
                      );
                      return;
                    }

                    //Return email
                    if (!context.mounted) return;
                    Navigator.pop(context, emailid.text.trim());

                    //show waiting dialog
                    showLoadingDialog(context, 'Please wait...');
                  },
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(right: 10),
                    child: Text('DONE', style: TextStyle(color: Colors.blue)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  return result;
}
