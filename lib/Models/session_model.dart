class SessionModel {
  final String id;
  final String courseId;
  final String date;

  new({required this.id, required this.courseId, required this.date});
  SessionModel.fromMap(Map<String, Object?> map)
    : id = map["id"].toString(),
      courseId = map["course_id"].toString(),
      date = map["Date"].toString();
}
