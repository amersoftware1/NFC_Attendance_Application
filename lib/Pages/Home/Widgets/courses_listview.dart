import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Pages/Home/Widgets/course_card.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';

class CoursesListview extends StatefulWidget {
  final List<CourseModel> courses;
  const new({super.key, required this.courses});

  @override
  State<CoursesListview> createState() => _CoursesListview();
}

class _CoursesListview extends State<CoursesListview> {
  @override
  Widget build(BuildContext context) {
    final courses = widget.courses;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (_, index) => CourseCard(course: courses[index]),
      ),
    );
  }
}
