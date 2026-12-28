import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/Home/Controller/home_page_controller.dart';
import 'package:nfc_attendace_app/Pages/Home/Widgets/add_course_dialog.dart';
import 'package:nfc_attendace_app/Pages/Home/Widgets/app_bar.dart';
import 'package:nfc_attendace_app/Pages/Home/Widgets/courses_listview.dart';
import 'package:nfc_attendace_app/Pages/Home/Widgets/floating_action_button.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _MainPage();
}

class _MainPage extends State<HomePage> {
  late HomePageController controller;

  @override
  void initState() {
    super.initState();
    controller = HomePageController();
  }

  void addCourse(String name, String section) {
    controller.addCourse(
      CourseModel(name: name, section: section, enrolledStudents: []),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PageAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ValueListenableBuilder(
          valueListenable: controller.getCourses(),
          builder: (context, value, child) {
            return CoursesListview(courses: value);
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: PageFloatingActionButton(
          onPressedShowDialog: AddCourseDialog(action: addCourse),
        ),
      ),
    );
  }
}
