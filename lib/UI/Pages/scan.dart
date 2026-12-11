import 'package:first_sprint_version_demo/Models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:first_sprint_version_demo/Models/student.dart';

import '../Custom/custom_table.dart';
import '../../Logic/student_service.dart';
import '../../Logic/nfc_service.dart';

class ScanPage extends StatefulWidget {
  final CourseModel course;
  const ScanPage({super.key, required this.course});

  @override
  State<StatefulWidget> createState() {
    return _ScanPage();
  }
}

class _ScanPage extends State<ScanPage> {
  String? _uid;
  bool? nfcStatus;
  List<Student> students = [];

  Future<void> readCard() async {
    late String uid;
    try {
      uid = await NfcService.poll();
      StudentService.insertStudent(uid);
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        _uid = uid;
        getScannedStudents();
      });
    }
  }

  void getNfcStatus() async {
    var status = await NfcService.getNfcStatus();
    setState(() {
      nfcStatus = status;
    });
  }

  void getScannedStudents() async {
    students = await StudentService.getAllScannedStudents();
  }

  @override
  void initState() {
    super.initState();
    getNfcStatus();
    getScannedStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(widget.course.name))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("the Scanned ID: $_uid"),
            ElevatedButton(
              onPressed: () async {
                await readCard();
              },
              child: Text("Start Scanning"),
            ),

            CustomTable(students: students),
          ],
        ),
      ),
    );
  }
}
