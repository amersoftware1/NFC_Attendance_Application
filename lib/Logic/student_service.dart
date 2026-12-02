import '../Models/student.dart';
import '../AccessLayer/student_repo.dart';

class StudentService {
  static final _repo = StudentRepo.students;

  static Student getStudentByUid(String uid) {
    Student student = _repo.firstWhere((element) => element.uid == uid);

    return student;
  }

  static void insertStudent(String uid) {
    _repo.add(Student(id: "PlaceHolder", name: "PlaceHolder", uid: uid));
  }

  static List<Student> getAllScannedStudents() {
    return _repo;
  }
}
