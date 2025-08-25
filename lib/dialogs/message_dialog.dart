import 'package:flutter/material.dart';

void showMessageDialog(BuildContext context, String message) {
  showDialog(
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
                'Message',
                style: TextStyle(color: Color(0xff8A9EBD), fontSize: 18),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 20, left: 15, right: 15),
            child: Text(message, style: TextStyle(color: Colors.white)),
          ),
          SizedBox(height: 15),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: EdgeInsetsGeometry.only(right: 10),
                child: Text('OK', style: TextStyle(color: Colors.blue)),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
