import 'package:flutter/material.dart';

class PageFloatingActionButton extends StatelessWidget {
  final Widget onPressedShowDialog;

  const PageFloatingActionButton({
    super.key,
    required this.onPressedShowDialog,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      crossAxisAlignment: .start,
      children: [
        FloatingActionButton(
          foregroundColor: Colors.black,
          backgroundColor: const Color.fromARGB(255, 255, 176, 32),
          tooltip: "Add Course",
          shape: CircleBorder(),
          onPressed: () =>
              showDialog(context: context, builder: (_) => onPressedShowDialog),
          child: Icon(Icons.add, size: 25, color: Colors.black),
        ),
      ],
    );
  }
}
