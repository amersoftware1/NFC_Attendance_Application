import 'package:flutter/material.dart';

class CustomScanButton extends StatelessWidget {
  const CustomScanButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: true,
      child: ElevatedButton(onPressed: () {}, child: Text("Start Scanning ")),
    );
  }
}
