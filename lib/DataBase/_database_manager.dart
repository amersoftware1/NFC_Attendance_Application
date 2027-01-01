import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

//Singelton class for database connection
class DatabaseManager {
  static late Future<Database> _database;
  static final DatabaseManager _instance = DatabaseManager._internal();

  //private named constructor
  DatabaseManager._internal();

  //factory constuctor, for returning the same instance everytime
  factory DatabaseManager() {
    return _instance;
  }

  Future<void> initDb() async {
    _database = openDatabase(
      join('Attendance.db'),
      version: 1,
      onCreate: (db, version) async {
        await createStudentsTable(db);
        await createCoursesTable(db);
        await createEnrolledTable(db);
        await createSessionsTable(db);
        await createAttendanceTable(db);
      },
    );
  }

  Future<Database> getDatabase() async {
    if (_database.runtimeType == Future<Database>) {
      await initDb();
    }
    return _database;
  }
}

//Higher order functions for creating all the tables
//note that the order of each table creation matters since we have tables sharing PK as FK
Future<void> createStudentsTable(Database db) async {
  await db.execute('''
    CREATE TABLE Students (
      id TEXT PRIMARY KEY,
      Name TEXT NOT NULL,
      card_id INTEGER UNIQUE
    );
  ''');
}

Future<void> createCoursesTable(Database db) async {
  await db.execute('''
    CREATE TABLE Courses (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL, 
      section TEXT NOT NULL
    );
  ''');
}

Future<void> createEnrolledTable(Database db) async {
  await db.execute('''
    CREATE TABLE Enrolled (
      student_id TEXT NOT NULL,
      course_id TEXT NOT NULL,

      PRIMARY KEY (student_id, course_id),

      FOREIGN KEY (student_id)
        REFERENCES Students(id)
        ON DELETE CASCADE,

      FOREIGN KEY (course_id)
        REFERENCES Courses(id)
        ON DELETE CASCADE
    );
  ''');
}

Future<void> createSessionsTable(Database db) async {
  await db.execute('''
    CREATE TABLE Sessions (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      course_id TEXT NOT NULL,
      Date TEXT NOT NULL,

      FOREIGN KEY (course_id)
        REFERENCES Courses(id)
        ON DELETE CASCADE
    );
  ''');
}

Future<void> createAttendanceTable(Database db) async {
  await db.execute('''
    CREATE TABLE Attendance (
      student_id TEXT NOT NULL,
      sessions_id INTEGER NOT NULL,
      status INTEGER NOT NULL,

      PRIMARY KEY (student_id, sessions_id),

      FOREIGN KEY (student_id)
        REFERENCES Students(id)
        ON DELETE CASCADE,

      FOREIGN KEY (sessions_id)
        REFERENCES Sessions(id)
        ON DELETE CASCADE
    );
  ''');
}
