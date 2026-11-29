import 'package:flutter/material.dart';

import '../Logic/nfc_scanner.dart';
import '../Models/student.dart';
import '../Logic/insert_student.dart';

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

  Future<void> readCard() async {
    try {
      _uid = await NfcScanner.poll();
      InsertStudent.insertIntoDB(_uid, "Placeholder");
      Student.scannedList.add(Student(id: _uid!, name: "placeholder"));
    } catch (e) {
      print(e);
    } finally {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Scanner Demo'))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Last Scanned ID: $_uid"),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () async {
                await readCard();
              },
              child: Text('Scan NFC Card'),
            ),
            Visibility(
              visible: Student.scannedList == [] ? true : false,
              child: CustomTable(students: Student.scannedList),
            ),
          ],
        ),
      ),
    );
  }
}
