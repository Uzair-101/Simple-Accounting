import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Icon? leadingIcon;
  final VoidCallback? leadingButtonAction;
  final List<Widget>? actions;
  final bool showBackButton;
  const CustomAppBar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.leadingButtonAction,
    this.actions,
    required this.showBackButton,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBackButton,
      leading: Padding(
        padding: EdgeInsetsGeometry.only(left: 12),
        child: showBackButton
            ? BackButton(color: Colors.white)
            : IconButton(onPressed: leadingButtonAction, icon: leadingIcon!),
      ),

      iconTheme: IconThemeData(color: Colors.white),
      elevation: 10,
      leadingWidth: 50,
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      backgroundColor: Color(0xff363643),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
