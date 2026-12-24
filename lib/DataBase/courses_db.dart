import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class CoursesDb {
  late final Future<Database> database;

  Future<void> initDb() async {
    final dbPath = await getDatabasesPath();
    database = openDatabase(
      join('RealAttendance2.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Courses (
            name TEXT PRIMARY KEY,
            section VARCHAR(1) NOT NULL
          )
        ''');
      },
    );
  }

  Future<dynamic> fetchMyCourses() async {
    var db = await database;
    var rows = await db.query('Courses');

    return rows;
  }

  Future<void> insertCourse(CourseModel course) async {
    var db = await database;
    await db.insert("Courses", {
      'name': course.name,
      'section': course.section,
    }, conflictAlgorithm: .replace);
  }
}
