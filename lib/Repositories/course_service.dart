import 'package:nfc_attendace_app/Models/course_model.dart';

import '../DataBase/courses_data.dart';
import '../DataBase/courses_db.dart';

class CoursesService {
  static Future<List<CourseModel>> getAllCoursesNames() async {
    var courses = await CoursesData.getCourses();
    List<CourseModel> myCourses = [];
    for (var i in courses) {
      myCourses.add(
        CourseModel(
          name: i['name'] as String,
          section: i['section'] as String,
          enrolledStudents: [],
        ),
      );
    }
    return myCourses;
  }

  static Future<List<String>> getAllCourses() async {
    return [];
  }
}
