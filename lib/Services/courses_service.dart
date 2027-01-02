import 'package:nfc_attendace_app/DataBase/data_access.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';

class CoursesService {
  final coursesDb = DatabaseAccess("Courses");

  Future<List<CourseModel>> getCourses() async {
    final courses = await coursesDb.getAll();

    return courses.map((element) {
      return CourseModel.fromMap(element);
    }).toList();
  }

  void addCourse(String name, String section) async {
    var value = {"name": name, "section": section};
    await coursesDb.insert(value);
  }
}
