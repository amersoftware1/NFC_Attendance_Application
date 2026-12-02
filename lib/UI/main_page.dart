import 'package:flutter/material.dart';
import 'package:first_sprint_version_demo/Models/student.dart';

import '../Logic/barrel.dart';
import 'Custom/custom_scan_button.dart';
import 'Custom/custom_table.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MainPage();
  }
}

class _MainPage extends State<MainPage> {
  String? _uid;
  List<Student> students = StudentService.getAllScannedStudents();

  Future<void> readCard() async {
    _uid = await NfcService.poll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Scanner Demo'))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("the Scanned ID: $_uid"),
            ElevatedButton(
              onPressed: () async {
                await readCard();
              },
              child: CustomScanButton(),
            ),
            CustomTable(students: students),
          ],
        ),
      ),
    );
  }
}
