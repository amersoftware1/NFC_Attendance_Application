import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/History/Page/History_page.dart';

class CourseCard extends StatefulWidget {
  final CourseModel course;
  const CourseCard({super.key, required this.course});

  @override
  State<StatefulWidget> createState() {
    return _CourseCard();
  }
}

class _CourseCard extends State<CourseCard> {
  @override
  Widget build(BuildContext context) {
    final course = widget.course;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HistoryPage(course: course)),
        );
      },
      child: Card(
        child: Column(
          children: [
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: .only(
                  topLeft: .circular(5),
                  topRight: .circular(5),
                ),
              ),
              contentPadding: .all(16),
              textColor: const Color.fromARGB(255, 255, 255, 255),
              iconColor: const Color.fromARGB(255, 57, 56, 78),
              tileColor: const Color.fromARGB(255, 57, 56, 78),
              leading: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 233, 233, 233),
                  borderRadius: .circular(18),
                ),
                height: 52,
                width: 52,
                child: Icon(Icons.mail, size: 30),
              ),
              title: Text(
                course.name,
                style: TextStyle(fontSize: 19, fontWeight: .bold),
              ),
              subtitle: SizedBox(
                child: Text(
                  'Section: ${course.section}',
                  style: TextStyle(fontSize: 14, fontWeight: .w400),
                ),
              ),
            ),

            ListTile(
              textColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: .only(
                  bottomLeft: .circular(5),
                  bottomRight: .circular(5),
                ),
              ),
              contentPadding: .all(14),
              tileColor: Color.fromARGB(255, 230, 228, 223),
              leading: Text(
                //TODO get number of students
                "Students: ",
                style: TextStyle(fontSize: 14, fontWeight: .w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
