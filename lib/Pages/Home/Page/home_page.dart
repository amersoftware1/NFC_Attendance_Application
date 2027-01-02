import 'package:flutter/material.dart';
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

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  void addCourse(String name, String section) {
    controller.addCourse(name, section);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PageAppBar(),

      body: FutureBuilder(
        future: controller.getCourses(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.hasError) {
            return Center(child: Text("Error: ${asyncSnapshot.error}"));
          }
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          return ValueListenableBuilder(
            valueListenable: asyncSnapshot.requireData,
            builder: (context, value, child) {
              return CoursesListview(courses: asyncSnapshot.requireData.value);
            },
          );
        },
      ),

      bottomNavigationBar: BottomAppBar(
        child: PageFloatingActionButton(
          onPressedShowDialog: AddCourseDialog(action: addCourse),
        ),
      ),
    );
  }
}
