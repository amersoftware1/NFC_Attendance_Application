import 'package:nfc_attendace_app/DataBase/courses_db.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';

class CoursesService {
  final coursesDb = CoursesDb();

  Future<List<CourseModel>> getCourses() async {
    final courses = await coursesDb.fetchMyCourses();

    return courses.map((element) {
      return CourseModel(
        id: element['id'].toString(),
        name: element['name'].toString(),
        section: element['section'].toString(),
      );
    }).toList();
  }

  void addCourse(String name, String section) async {
    await coursesDb.insertCourse(name, section);
  }
}
