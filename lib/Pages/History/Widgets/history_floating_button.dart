import 'package:flutter/material.dart';

class PageFloaingActionButton extends StatelessWidget {
  final dynamic onPressed;
  const new({super.key, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        elevation: .all(5),
        backgroundColor: .all(Colors.orange),
      ),
      child: SizedBox(
        width: 183,
        height: 52,
        child: Center(
          child: Text(
            "Take Attendance",
            style: TextStyle(
              fontSize: 14,
              fontWeight: .bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
