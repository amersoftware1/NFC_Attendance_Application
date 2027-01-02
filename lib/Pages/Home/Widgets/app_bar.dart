import 'package:flutter/material.dart';

class PageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PageAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 20,
      toolbarHeight: 80,
      backgroundColor: const Color.fromARGB(255, 57, 56, 78),
      title: Text(
        "My Courses",
        style: TextStyle(fontSize: 26, fontWeight: .bold, color: Colors.white),
        textAlign: .start,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(88);
}
