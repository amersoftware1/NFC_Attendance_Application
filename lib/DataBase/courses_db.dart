import 'package:nfc_attendace_app/DataBase/_database_manager.dart';

class CoursesDb {
  final dbManager = DatabaseManager();

  Future<List<Map<String, Object?>>> fetchMyCourses() async {
    var connection = await dbManager.getDatabase();
    var rows = await connection.query('Courses');
    return rows;
  }

  Future<void> insertCourse(String name, String section) async {
    var connection = await dbManager.getDatabase();
    await connection.insert("Courses", {
      'name': name,
      'section': section,
    }, conflictAlgorithm: .replace);
  }
}
