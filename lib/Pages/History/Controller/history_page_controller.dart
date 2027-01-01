import 'package:flutter/foundation.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Models/session_model.dart';
import 'package:nfc_attendace_app/Services/sessions_service.dart';

class HistoryPageController {
  final CourseModel course;
  final _sessions = ValueNotifier<List<SessionModel>>([]);
  late SessionService sessionService;

  HistoryPageController(this.course) {
    sessionService = SessionService(course: course);
  }

  Future<ValueNotifier<List<SessionModel>>> getSessions() async {
    _sessions.value = [...await sessionService.getSessions()];
    return _sessions;
  }

  void addSession(String date) {
    sessionService.addSession(course.id, date);
    getSessions();
  }

  void dispose() {
    _sessions.dispose();
  }
}
