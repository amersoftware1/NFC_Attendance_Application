class Student {
  final String id;
  final String name;
  final String uid;

  Student({required this.id, required this.name, required this.uid});
  Student.empty({this.id = 'empty', this.name = 'empty', this.uid = "empty"});
}
