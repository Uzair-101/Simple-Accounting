// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class Icon_Button extends StatelessWidget {
  final String buttonName;
  final Color bgColor;
  final Color containerColor;
  final String imagePath;
  final VoidCallback callback;

  const Icon_Button({
    super.key,
    required this.buttonName,
    required this.bgColor,
    required this.containerColor,
    required this.imagePath,
    required this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        callback();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        padding: EdgeInsets.symmetric(vertical: 0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
      ), // style
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Icon aligned to the left
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(7),
                  bottomLeft: Radius.circular(7),
                ),
                color: containerColor,
              ),

              child: Center(
                child: Image.asset(
                  imagePath,
                  color: Colors.white,
                  height: 25,
                  width: 25,
                ),
              ),
            ),
          ),

          Text(
            buttonName,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
