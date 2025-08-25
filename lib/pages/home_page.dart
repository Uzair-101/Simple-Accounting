import 'package:flutter/material.dart';
import 'package:simple_accounting/pages/sign_up_page.dart';
import 'package:simple_accounting/firebase_services/authServices.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff19191F),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignUpPage()),
              );
              final auth = AuthService();
              await auth.logoutUser();
              //logout test
            },
            child: Text('LOGOUT'),
          ),
        ),
      ),
    );
  }
}
