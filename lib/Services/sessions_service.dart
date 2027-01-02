import 'package:nfc_attendace_app/DataBase/data_access.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Models/session_model.dart';

class SessionService {
  final sessionsDb = DatabaseAccess("Sessions");
  final CourseModel course;

  SessionService({required this.course});

  Future<List<SessionModel>> getSessions() async {
    final sessions = await sessionsDb.getAll(
      whereClause: "course_id = ${course.id}",
    );

    return sessions.map((element) {
      return SessionModel.fromMap(element);
    }).toList();
  }

  void addSession(String courseId, String date) async {
    var value = {"course_id": courseId, "Date": date};
    await sessionsDb.insert(value);
  }
}
