import 'package:nfc_attendace_app/DataBase/_database_manager.dart';

class SessionsDb {
  final dbManager = DatabaseManager();

  Future<List<Map<String, Object?>>> fetchMySessions(String courseId) async {
    var connection = await dbManager.getDatabase();
    var rows = await connection.query(
      'Sessions',
      where: "COURSE_ID = $courseId",
    );
    return rows;
  }

  Future<void> insertSession(String courseId, String date) async {
    var connection = await dbManager.getDatabase();
    await connection.insert("Sessions", {
      'course_id': courseId,
      'date': date,
    }, conflictAlgorithm: .replace);
  }
}
