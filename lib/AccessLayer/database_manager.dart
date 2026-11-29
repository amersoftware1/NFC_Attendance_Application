import 'package:sqlite3/sqlite3.dart';
import 'package:first_sprint_version_demo/Models/student.dart';

class DatabaseManager {
  static final Database _db = sqlite3.open('DB.db');
  static final _studentsTable = "Students";

  static void startDB() {
    _db.execute('''CREATE TABLE IF NOT EXISTS
       $_studentsTable (
       id INTEGER PRIMARY KEY,
       name TEXT NOT NULL)
       ''');
  }

  static void insert(int id, String name) {
    try {
      _db.execute('INSERT INTO $_studentsTable (id, name) VALUES (?,?)', [
        id,
        name,
      ]);
    } catch (e) {
      rethrow;
    }
  }

  static void closeDb() {
    _db.dispose();
  }
}
