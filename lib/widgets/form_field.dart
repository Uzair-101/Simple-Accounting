// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText,
    required this.prefixIcon,
    this.containerColor = const Color(0xff363643),
    this.suffixIcon,
    required this.validator,
  });
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Icon prefixIcon;
  final Color? containerColor;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.blue,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 10),

          filled: true,
          fillColor: Color(0xff363643),
          hint: Text(
            hintText,
            style: TextStyle(color: Color(0xffCBCFD7), fontSize: 18),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(5),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(5),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide.none,
          ),
          suffixIcon: suffixIcon,
          prefixIcon: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(width: 0.1, color: Color(0xffCBCFD7)),
              ),
              color: containerColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(5),
                bottomLeft: Radius.circular(5),
              ),
            ),
            margin: EdgeInsets.only(right: 5),

            child: prefixIcon,
          ),
        ),
      ),
    );
  }
}
