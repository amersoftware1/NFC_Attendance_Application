import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class CoursesDb {
  late final Future<Database> database;

  Future<void> initDb() async {
    final dbPath = await getDatabasesPath();
    database = openDatabase(
      join('Attendance2.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Courses (
            id INTEGER PRIMARY KEY,
            content TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> insertRandom() async {
    final db = await database;
    print(await getDatabasesPath());
    await db.insert('Courses', {
      'id': 222222222,
      'content': 'Hello please work',
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
