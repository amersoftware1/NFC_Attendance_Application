import 'package:first_sprint_version_demo/UI/Pages/scan.dart';
import 'package:flutter/material.dart';

import '../../Models/course_model.dart';

class CourseCard extends StatelessWidget {
  final CourseModel course;
  const CourseCard({super.key, required this.course});
  // Temporary constructor
  const CourseCard.empty({
    super.key,
    this.course = const CourseModel(
      name: "Empty",
      section: 'X',
      enrolledStudents: [],
    ),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        color: const Color.fromARGB(217, 96, 128, 91),
        elevation: 10.0,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ScanPage(course: course)),
            );
          },
          borderRadius: .all(.circular(10)),
          child: Padding(
            padding: .all(28),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  height: 64,
                  child: Icon(Icons.bookmark, size: 60.0),
                ),
                SizedBox(width: 24),
                Column(
                  children: [
                    Text(course.name, style: TextStyle(fontSize: 30)),
                    SizedBox(height: 4),
                    Text(
                      'Section ${course.section}',
                      style: TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
