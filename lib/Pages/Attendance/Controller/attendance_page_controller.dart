import 'package:nfc_attendace_app/Models/student_model.dart';

class AttendancePageController {
  // TODO implement actual logic
  bool getNfcStatus() {
    return true;
  }

  Future<Student> startScanningCards() async {
    return Student(id: "temp", name: "temp", uid: "temp");
  }
}
