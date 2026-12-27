import 'package:flutter/material.dart';

class NfcStatusContainer extends StatelessWidget {
  final bool isNfcEnabled;
  const new({super.key, required this.isNfcEnabled});

  @override
  Widget build(BuildContext context) {
    Color backgroundcolor = isNfcEnabled
        ? const Color.fromARGB(111, 76, 175, 79)
        : const Color.fromARGB(177, 80, 77, 77);
    String text = isNfcEnabled ? "NFC is active" : "NFC is NOT active";

    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: .circular(12),
        color: backgroundcolor,
      ),
      child: Center(child: Text(text)),
    );
  }
}
