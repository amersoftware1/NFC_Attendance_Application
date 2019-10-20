import 'package:nfc_attendace_app/Models/attendance_table_model.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Models/session_model.dart';
import 'package:nfc_attendace_app/Models/student_model.dart';

class HistoryPageController {
  final CourseModel course;

  new({required this.course});

  List<SessionModel> getCourseSessions(CourseModel course) {
    return [
      SessionModel(
        date: DateTime.now(),
        attendanceTables: AttendanceTableModel(
          presentStudents: [Student.empty()],
          absentStudents: [Student.empty()],
        ),
      ),
    ];
  }
}
