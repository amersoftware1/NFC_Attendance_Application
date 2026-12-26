import 'package:flutter/material.dart';

class HistoryAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;

  const HistoryAppBar({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 20,
      toolbarHeight: 80,
      backgroundColor: const Color.fromARGB(255, 57, 56, 78),
      title: ListTile(
        title: Text(
          "Attendace History",
          style: TextStyle(
            fontSize: 26,
            fontWeight: .bold,
            color: Colors.white,
          ),
          textAlign: .start,
        ),
        subtitle: Text(
          "Course: $title\nSection: $subtitle",
          style: TextStyle(
            fontSize: 14,
            color: const Color.fromARGB(255, 204, 201, 201),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(88);
}
