import 'package:flutter/foundation.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';

class HomePageController {
  final _courses = ValueNotifier<List<CourseModel>>([]);

  //TODO implement actual locgic for getting courses from the repository
  ValueNotifier<List<CourseModel>> getCourses() {
    return _courses;
  }

  void addCourse(CourseModel course) {
    _courses.value = [..._courses.value, course];
  }

  //TODO add this to the page's dispose function using this class
  void dispose() {
    _courses.dispose();
  }
}
