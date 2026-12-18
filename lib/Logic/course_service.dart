import 'package:first_sprint_version_demo/Models/course_model.dart';

import '../AccessLayer/courses_data.dart';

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
}
