import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Controller/attendance_page_controller.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Controller/nfc_service.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/attendace_app_bar.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/attendance_listview.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/nfc_status_container.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/attendance_button.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/student_card.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Widgets/students_counter.dart';

class AttendancePage extends StatefulWidget {
  final CourseModel course;
  final dynamic createSession;

  const new({super.key, required this.course, this.createSession});

  @override
  State<AttendancePage> createState() => _AttendancePage();
}

class _AttendancePage extends State<AttendancePage> {
  late NfcService nfcService;
  late AttendancePageController controller;

  @override
  void initState() {
    super.initState();
    nfcService = NfcService();
    controller = AttendancePageController(widget.course);
  }

  @override
  void dispose() {
    super.dispose();
  }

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
            FutureBuilder(
              future: nfcService.getNfcStatus(),
              builder: (context, asyncSnapshot) {
                if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                  return ElevatedButton(onPressed: () {}, child: Text("Error"));
                }
                if (asyncSnapshot.hasData) {}
                return ValueListenableBuilder(
                  valueListenable: asyncSnapshot.requireData,
                  builder: (context, value, child) {
                    return NfcStatusContainer(isNfcEnabled: value);
                  },
                );
              },
            ),

            StudentsCounter(),
            Expanded(child: AttendanceListView(cards: [])),
          ],
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        child: TakeAttendanceButton(onPressed: widget.createSession),
      ),
    );
  }
}
