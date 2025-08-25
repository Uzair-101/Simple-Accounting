// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class SettingsListTile extends StatelessWidget {
  const SettingsListTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.onPressed,
  });
  final String title;
  final String subtitle;
  final Icon leadingIcon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Color(0xff363643),
      iconColor: Colors.white,
      title: Text(title, style: TextStyle(color: Colors.white, fontSize: 15)),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Color(0xff8B9DBD), fontSize: 11),
      ),
      leading: leadingIcon,
      onTap: () {
        onPressed();
      },
    );
  }
}
