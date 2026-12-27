import 'package:flutter/material.dart';

class ScanButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ButtonStyle(
        elevation: .all(5),
        backgroundColor: .all(const Color.fromARGB(255, 4, 24, 112)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text("Start Scanning", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
