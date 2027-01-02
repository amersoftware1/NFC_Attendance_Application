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
  late HistoryPageController controller;

  @override
  void initState() {
    super.initState();
    controller = HistoryPageController(widget.course);
  }

  void createSession(String date) {
    controller.addSession(date);
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;

    return Scaffold(
      appBar: HistoryAppBar(title: course.name, subtitle: course.section),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: FutureBuilder(
          future: controller.getSessions(),
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.hasError) {
              return Center(child: Text("Error: ${asyncSnapshot.error}"));
            }
            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            return ValueListenableBuilder(
              valueListenable: asyncSnapshot.requireData,
              builder: (context, value, child) {
                return ListView.builder(
                  itemCount: value.length,
                  itemBuilder: (context, index) {
                    return CourseHistoryCard(date: value[index].date);
                  },
                );
              },
            );
          },
        ),
      ),

      floatingActionButton: PageFloaingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  AttendancePage(course: course, createSession: createSession),
            ),
          );
        },
      ),
    );
  }
}
