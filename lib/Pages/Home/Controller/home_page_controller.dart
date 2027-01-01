import 'package:flutter/foundation.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Services/courses_service.dart';

class HomePageController {
  final _courses = ValueNotifier<List<CourseModel>>([]);
  final CoursesService coursesService = CoursesService();

  Future<ValueNotifier<List<CourseModel>>> getCourses() async {
    _courses.value = [...await coursesService.getCourses()];
    return _courses;
  }

  void addCourse(String name, String section) {
    coursesService.addCourse(name, section);
    getCourses();
  }

  void dispose() {
    _courses.dispose();
  }
}
