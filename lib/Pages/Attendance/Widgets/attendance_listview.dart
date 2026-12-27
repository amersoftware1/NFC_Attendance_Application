import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Pages/History/Widgets/course_history_card.dart';

class AttendanceListView extends StatefulWidget {
  final List<Card> cards;
  const new({super.key, required this.cards});
  @override
  State<AttendanceListView> createState() => _CoursesListview();
}

class _CoursesListview extends State<AttendanceListView> {
  @override
  Widget build(BuildContext context) {
    final cards = widget.cards;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView.builder(
        itemCount: cards.length,
        itemBuilder: (_, index) => cards[index],
      ),
    );
  }
}
