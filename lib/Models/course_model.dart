class CourseModel {
  final String id;
  final String name;
  final String section;

  new({required this.id, required this.name, required this.section});

  @override
  String toString() {
    return "name: $name , section :$section  , ID: $id";
  }
}
