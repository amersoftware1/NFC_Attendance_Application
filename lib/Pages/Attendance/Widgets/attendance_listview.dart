import 'package:flutter/material.dart';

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

    return ListView.builder(
      itemCount: cards.length,
      itemBuilder: (_, index) => cards[index],
    );
  }
}
