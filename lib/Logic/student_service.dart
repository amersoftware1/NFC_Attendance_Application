import '../Models/student.dart';
import '../AccessLayer/data_access.dart';

class StudentService {
  static final _repo = [];

  static Student getStudentByUid(String uid) {
    Student student = _repo.firstWhere((element) => element.uid == uid);

    return student;
  }

  static void insertStudent(String uid) async {
    await DataBase.addStudent(Student(id: '490', name: "Blitz", uid: uid));
  }

  static Future<List<Student>> getAllScannedStudents() async {
    return await DataBase.fetch();
  }
}
