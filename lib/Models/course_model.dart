class CourseModel {
  final String name;
  final String section;
  final List<String> enrolledStudents;

  const CourseModel({
    required this.name,
    required this.section,
    required this.enrolledStudents,
  });

  factory CourseModel.fromJson(Map<String, Object?> json) {
    return CourseModel(
      name: json['name'] as String,
      section: json['section'] as String,
      enrolledStudents: json['enrolledStudents'] as List<String>,
    );
  }

  @override
  String toString() {
    return "name: $name , section :$section , students: $enrolledStudents";
  }
}
