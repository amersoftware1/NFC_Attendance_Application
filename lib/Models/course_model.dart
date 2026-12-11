import 'package:first_sprint_version_demo/Models/student.dart';
import 'package:flutter/material.dart';

class CourseModel {
  final IconData courseIcon = Icons.abc_outlined;
  final List<Student> enrolledStudents;
  final String name;
  final String section;

  const CourseModel({
    required this.name,
    required this.section,
    required this.enrolledStudents,
  });
}
