import 'package:flutter/material.dart';

class TakeAttendanceButton extends StatelessWidget {
  final dynamic onPressed;

  const new({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onPressed(DateTime.now().toString());
      },
      style: ButtonStyle(
        elevation: .all(5),
        backgroundColor: .all(const Color.fromARGB(255, 4, 24, 112)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text("Take Attendance", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
