
abstract class DatabaseService {

  Future<void> open();

  Future<List<Map<String, Object?>>> getAll(String table, {String? where, List<Object?>? whereArgs});

  Future<void> insert(String table, Map<String, Object?> values);

}