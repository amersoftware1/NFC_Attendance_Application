import 'package:nfc_attendace_app/Models/attendance_table_model.dart';

class SessionModel {
  final DateTime date;
  final AttendanceTableModel attendanceTables;

  new({required this.date, required this.attendanceTables});
}
