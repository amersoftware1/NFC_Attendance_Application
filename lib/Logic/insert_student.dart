import 'package:first_sprint_version_demo/AccessLayer/database_manager.dart';

typedef Dbm = DatabaseManager;

class InsertStudent {
  static void insertIntoDB(dynamic id, dynamic name) {
    id = int.parse(id);
    name = name.toString();

    if (id == null || id == " ") {
      throw Exception("invalid ID");
    }
    if (name == null || name == "") {
      throw Exception("invalid Name");
    }

    try {
      Dbm.insert(id, name);
    } catch (e) {
      rethrow;
    }
  }
}
