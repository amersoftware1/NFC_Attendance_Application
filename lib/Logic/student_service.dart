import '../Models/student.dart';
import '../AccessLayer/data_access.dart';

import 'dart:math';

class StudentService {
  static final _repo = [];

  static Student getStudentByUid(String uid) {
    Student student = _repo.firstWhere((element) => element.uid == uid);
    return student;
  }

  static void insertStudent(String uid) async {
    Random random = Random();
    try {
      await DataBase.addStudent(
        Student(id: '${random.nextInt(100)}', name: "PlaceHolder", uid: uid),
      );
    } catch (e) {
      throw Exception("Erorr has Occured");
    }
  }

  static Future<List<Student>> getAllScannedStudents() async {
    return await DataBase.fetch();
  }
}
