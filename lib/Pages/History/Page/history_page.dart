import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/History/UI/course_history_card.dart';
import 'package:nfc_attendace_app/Pages/History/UI/history_app_bar.dart';
import 'package:nfc_attendace_app/Pages/History/UI/history_cards_listview.dart';
import 'package:nfc_attendace_app/Pages/History/UI/history_floating_button.dart';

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

    return Scaffold(
      appBar: HistoryAppBar(title: course.name, subtitle: course.section),
      body: CoursesHistoryListview(
        cards: [...List.generate(20, (_) => CourseHistoryCard())],
      ),
      floatingActionButton: PageFloaingActionButton(onPressed: () {}),
    );
  }
}
