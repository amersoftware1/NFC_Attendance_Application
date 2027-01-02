import 'package:nfc_attendace_app/DataBase/database_manager.dart';

class DatabaseAccess {
  final String tableName;

  new(this.tableName);

  Future<List<Map<String, Object?>>> getAll({String? whereClause}) async {
    var db = await DatabaseManager.database;
    List<Map<String, Object?>> rows;

    if (whereClause == null || whereClause.isEmpty) {
      rows = await db.query(tableName);
    } else {
      rows = await db.query(tableName, where: whereClause);
    }

    return rows;
  }

  Future<void> insert(Map<String, Object?> value) async {
    var db = await DatabaseManager.database;
    await db.insert(tableName, value);
  }
}
