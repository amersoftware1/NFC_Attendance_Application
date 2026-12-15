import '../AccessLayer/courses_data.dart';

class CoursesService {
  static Future<List<String>> getAllCoursesNames() async {
    var courses = await CoursesData.getCourses();
    List<String> myCourses = [];
    courses[0]['name'];
    for (var i in courses) {
      myCourses.add(i['name']);
    }
    return myCourses;
  }
}
