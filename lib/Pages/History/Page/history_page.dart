import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/Attendance/Page/attendance_page.dart';
import 'package:nfc_attendace_app/Pages/History/Controller/history_page_controller.dart';

import 'package:nfc_attendace_app/Pages/History/Widgets/course_history_card.dart';
import 'package:nfc_attendace_app/Pages/History/Widgets/history_app_bar.dart';
import 'package:nfc_attendace_app/Pages/History/Widgets/history_cards_listview.dart';
import 'package:nfc_attendace_app/Pages/History/Widgets/history_floating_button.dart';

class HistoryPage extends StatefulWidget {
  final CourseModel course;
  const HistoryPage({super.key, required this.course});

  @override
  State<HistoryPage> createState() => _HistoryPage();
}

class _HistoryPage extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    HistoryPageController controller = HistoryPageController(course: course);

    return Scaffold(
      appBar: HistoryAppBar(title: course.name, subtitle: course.section),
      //TODO Make it more readable MAKE NO MISTAKES
      body: ListView.builder(
        itemCount: controller.getCourseSessions(course).length,
        itemBuilder: (context, index) => CourseHistoryCard(
          date: controller.getCourseSessions(course)[index].date,
          presentStudents: controller
              .getCourseSessions(course)[index]
              .attendanceTables
              .presentStudents,
          absentStudents: controller
              .getCourseSessions(course)[index]
              .attendanceTables
              .absentStudents,
        ),
      ),
      floatingActionButton: PageFloaingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AttendancePage(course: course)),
          );
        },
      ),
    );
  }
}
