import 'package:first_sprint_version_demo/Models/course_model.dart';
import 'package:flutter/material.dart';

import '../Custom/courses_page_app_bar.dart';
import '../Custom/course_card.dart';
import '../Custom/custom_bottom_navigation_bar.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() {
    return _CoursesPage();
  }
}

class _CoursesPage extends State<CoursesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      bottomNavigationBar: CustomBottomNavigationBar(),
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              ...List.generate(10, (index) => CourseCard.empty()),
              CourseCard(
                course: CourseModel(
                  name: "C++",
                  section: '2',
                  enrolledStudents: [],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
