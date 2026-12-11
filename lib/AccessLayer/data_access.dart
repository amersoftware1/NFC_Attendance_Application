import '../Models/student.dart';

import 'package:sqflite/sqflite.dart';

class DataBase {
  static late Database db;

  static Future<void> initDb() async {
    db = await openDatabase(
      'Attendance.db', // relative to getDatabasesPath()
      version: 1,
      onCreate: (db, version) => db.execute(
        '''CREATE TABLE Students (S_id INTEGER PRIMARY KEY,U_id INTEGER NOT NULL, Name TEXT NOT NULL)
        CREATE TABLE Course (C_id INTEGER PRIMARY KEY,Name TEXT NOT NULL )
        CREATE TABLE Enrolled (C_Id INTEGER PRIMARY KEY , S_id INTEGER PRIMARY KEY )''',
      ),
    );
  }

  static Future<void> addStudent(Student student) async {
    await db.insert('Students', {
      "S_id": student.id,
      "U_id": student.uid,
      "Name": student.name,
    });
  }

  static Future<List<Student>> fetch() async {
    List<Map<String, Object?>> rows = await db.query('Students');

    List<Student> students = rows
        .map(
          (data) => Student(
            id: data['S_id'].toString(),
            name: data['Name'].toString(),
            uid: data['U_id'].toString(),
          ),
        )
        .toList();

    return students;
  }
}
