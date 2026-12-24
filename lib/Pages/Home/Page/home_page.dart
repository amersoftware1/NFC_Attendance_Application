import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Pages/Home/UI/app_bar.dart';
import 'package:nfc_attendace_app/Pages/Home/UI/courses_listview.dart';
import 'package:nfc_attendace_app/Pages/Home/UI/floating_action_button.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _MainPage();
}

class _MainPage extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PageAppBar(),
      body: CoursesListview(courses: []),
      floatingActionButton: PageFloatingActionButton(),
    );
  }
}
