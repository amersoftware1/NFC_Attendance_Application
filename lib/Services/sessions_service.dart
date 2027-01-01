// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:nfc_attendace_app/DataBase/sessions_db.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Models/session_model.dart';

class SessionService {
  final sessionsDb = SessionsDb();
  final CourseModel course;

  SessionService({required this.course});

  Future<List<SessionModel>> getSessions() async {
    final sessions = await sessionsDb.fetchMySessions(course.id);
    return sessions.map((element) {
      return SessionModel(
        id: element['id'].toString(),
        courseId: element['course_id'].toString(),
        date: element['Date'].toString(),
      );
    }).toList();
  }

  void addSession(String courseId, String date) async {
    await sessionsDb.insertSession(courseId, date);
  }
}
