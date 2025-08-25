import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_accounting/pages/signature_page.dart';
import 'package:simple_accounting/providers/user_profile_page_providers.dart';
import 'package:simple_accounting/utils/helpers.dart';

void showSignatureDialog(BuildContext context, WidgetRef ref) {
  showDialog(
    context: context,
    builder: (context) => SimpleDialog(
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.zero,
      backgroundColor: Color(0xff363643),
      shape: BeveledRectangleBorder(),
      titlePadding: EdgeInsetsGeometry.only(left: 10),

      children: [
        SizedBox(
          height: 52,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                'Add Signature',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),

        Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
        SizedBox(
          height: 52,
          child: Center(
            child: TextButton(
              onPressed: () async {
                Navigator.pop(context);
                final pickedSignature = await pickImage(ref);
                if (pickedSignature != null) {
                  ref.read(signatureProvider.notifier).state = pickedSignature;
                }
              },
              child: Text(
                'FROM GALLARY',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
        Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
        SizedBox(
          height: 52,
          child: Center(
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignaturePage()),
                );
              },

              child: Text(
                'MANUAL SIGNATURE',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
