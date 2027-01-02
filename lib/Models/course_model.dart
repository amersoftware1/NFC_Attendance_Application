class CourseModel {
  final String id;
  final String name;
  final String section;

  new({required this.id, required this.name, required this.section});

  CourseModel.fromMap(Map<String, Object?> map)
    : id = map['id'].toString(),
      name = map['name'].toString(),
      section = map['section'].toString();
}
