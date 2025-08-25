// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

class Text_Button extends StatelessWidget {
  const Text_Button({
    super.key,
    required this.simpleText,
    required this.simpleTextColor,
    required this.richText,
    required this.richTextColor,
    required this.callback,
  });

  final String simpleText;
  final Color simpleTextColor;
  final String richText;
  final Color richTextColor;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        overlayColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
      ),
      onPressed: () {
        callback();
      },
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: simpleText,
              style: TextStyle(color: simpleTextColor, fontSize: 16),
            ),

            TextSpan(
              text: richText,
              style: TextStyle(color: richTextColor, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
