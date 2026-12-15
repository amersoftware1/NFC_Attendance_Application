import 'package:first_sprint_version_demo/AccessLayer/courses_data.dart';
import 'package:flutter/material.dart';

import '../Pages/history.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,

      title: const Text(
        'Main Page',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),

      actions: [
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            showCreateCourseDialog(context);
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(57);
}

void showCreateCourseDialog(BuildContext context) {
  var courseCont = TextEditingController();
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Create Course'),
        actions: [
          TextField(
            controller: courseCont,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Course Name',
            ),
          ),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Section',
            ),
          ),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  CoursesData.saveCourse([courseCont.text]);
                  Navigator.pop(context);
                },
                child: Text('Create'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel'),
              ),
            ],
          ),
        ],
      );
    },
  );
}
