class Student {
  final String id;
  final String name;
  final String uid;

  Student({required this.id, required this.name, required this.uid});

  Student.fromMap(Map<String, Object?> map)
    : name = map["name"].toString(),
      id = map["id"].toString(),
      uid = map["uid"].toString();
}
