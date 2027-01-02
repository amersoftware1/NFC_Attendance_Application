import 'package:flutter/foundation.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Models/student_model.dart';
import 'package:nfc_attendace_app/Services/students_service.dart';

class AttendancePageController {
  final CourseModel course;
  final _students = ValueNotifier<List<Student>>([]);
  late StudentsService studentService;

  new(this.course) {
    studentService = StudentsService(course: course);
  }

  // Future<ValueNotifier<List<Student>>> getStudents() {
  //   _students.value = [... await studentService.getStudents()];
  //   return _students ;
  // }

  void addStudent(String name, String id, [String? uid]) {}

  void dispose() {
    _students.dispose();
  }
}
