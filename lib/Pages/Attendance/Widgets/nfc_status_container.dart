import 'package:flutter/material.dart';

class NfcStatusContainer extends StatelessWidget {
  final bool isNfcEnabled;
  const new({super.key, required this.isNfcEnabled});

  @override
  Widget build(BuildContext context) {
    Color backgroundcolor = isNfcEnabled
        ? const Color.fromARGB(61, 13, 192, 19)
        : const Color.fromARGB(177, 80, 77, 77);
    String text = isNfcEnabled ? "NFC is active" : "NFC is NOT active";

    return Card(
      color: backgroundcolor,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: const Color.fromARGB(78, 89, 90, 89)),
      ),
      child: ListTile(
        contentPadding: .all(5),
        title: Center(
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontWeight: .bold),
          ),
        ),
      ),
    );
  }
}
