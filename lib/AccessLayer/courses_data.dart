import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

//import 'dart:io';

class CoursesData {
  static Future<dynamic> getCourses() async {
    // File file = File(r"assets\courses.json");
    // String content = await file.readAsString();

    final String response = await rootBundle.loadString('assets/courses.json');
    final data = await json.decode(response);

    return data["courses"];
  }

  static void saveCourse(List<String> course) {
    File file = File(r"assets\courses.json");

    String json = jsonEncode(course);
    file.writeAsString(json, mode: FileMode.append);
  }
}
