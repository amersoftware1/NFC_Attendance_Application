import 'package:nfc_attendace_app/DataBase/data_access.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Models/student_model.dart';

class StudentsService {
  final studentDb = DatabaseAccess("Students");
  final CourseModel course;

  StudentsService({required this.course});

  Future<List<Student>> getSessions() async {
    final sessions = await studentDb.getAll(
      whereClause: "Course_id = ${course.id}",
    );
    return sessions.map((element) {
      return Student.fromMap(element);
    }).toList();
  }

  void addStudent(String id, String name, String? uid) async {
    var value = {"id": id, "name": name, "uid": uid};
    await studentDb.insert(value);
  }
}
