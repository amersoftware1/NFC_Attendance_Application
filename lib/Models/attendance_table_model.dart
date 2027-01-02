import 'package:nfc_attendace_app/Models/student_model.dart';

class AttendanceTableModel {
  final List<Student> presentStudents;
  final List<Student> absentStudents;

  new({required this.presentStudents, required this.absentStudents});
}
