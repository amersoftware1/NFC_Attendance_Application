import 'package:nfc_attendace_app/Models/student.dart';

class CourseModel {
  final String name;
  final String section;
  final List<Student> enrolledStudents;

  const CourseModel({
    required this.name,
    required this.section,
    required this.enrolledStudents,
  });

  @override
  String toString() {
    return "name: $name , section :$section , students: $enrolledStudents";
  }
}
