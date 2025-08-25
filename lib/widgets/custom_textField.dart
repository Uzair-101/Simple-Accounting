// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    super.key,
    required this.fieldName,
    required this.hintText,
    this.validator,
    required this.controller,
  });
  final String fieldName;
  final String hintText;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      color: Color(0xff363643),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Text(
              fieldName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          Expanded(
            child: TextFormField(
              validator: validator,
              cursorColor: Colors.blue,
              controller: controller,
              textAlign: TextAlign.right,

              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hint: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    hintText,
                    style: TextStyle(color: Color(0xff8B9DBD)),
                  ),
                ),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 10,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
