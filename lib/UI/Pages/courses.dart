import 'package:nfc_attendace_app/Repositories/course_service.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:flutter/material.dart';

import '../Custom/courses_page_app_bar.dart';
import '../Custom/course_card.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() {
    return _CoursesPage();
  }
}

class _CoursesPage extends State<CoursesPage> {
  List<CourseModel> coursesToShow = [];

  @override
  void initState() {
    super.initState();
    loadCourses();
  }

  Future<void> loadCourses() async {
    coursesToShow = await CoursesService.getAllCoursesNames();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              ...List.generate(
                coursesToShow.length,
                (index) => CourseCard(course: coursesToShow[index]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
