import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/attendace_app_bar.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/attendance_listview.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/nfc_status_container.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/scan_button.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/student_card.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/students_counter.dart';

class AttendancePage extends StatefulWidget {
  final CourseModel course;
  const new({super.key, required this.course});

  @override
  State<AttendancePage> createState() => _AttendancePage();
}

class _AttendancePage extends State<AttendancePage> {
  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    return Scaffold(
      appBar: AttendanceAppBar(title: course.name, subtitle: course.section),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 12,
          children: [
            NfcStatusContainer(isNfcEnabled: false),
            StudentsCounter(),
            Expanded(
              child: AttendanceListView(
                cards: [...List.generate(10, (_) => AttendanceStudentCard())],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(child: ScanButton()),
    );
  }
}
