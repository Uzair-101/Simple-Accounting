// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CutomBottomButton extends StatelessWidget {
  final String text;
  final Color textcolor;
  final VoidCallback onPressed;
  const CutomBottomButton({
    super.key,
    required this.text,
    required this.textcolor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onPressed();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff283142),
        shape: BeveledRectangleBorder(),
        minimumSize: Size.fromHeight(48), // full width
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textcolor,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}
