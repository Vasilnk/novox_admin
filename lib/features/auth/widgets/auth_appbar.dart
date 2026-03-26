import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';

class AuthAppbar extends StatelessWidget implements PreferredSizeWidget {
  const AuthAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: appBackground,
      leading: Row(
        children: [
          SizedBox(width: 15),
          SizedBox(width: 40, child: Image.asset('assets/images/logo.png')),
        ],
      ),
      title: Text(
        ' Novox',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 22,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(70);
}
