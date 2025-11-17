import 'package:bicycleapp/services/database_service.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class IDatabaseservice extends DatabaseService{

  IDatabaseservice._private();

  static IDatabaseservice? _instance;

  factory IDatabaseservice(){
    return _instance ??= IDatabaseservice._private();
  }

  late final Database _db;

  @override
  Future<void> open() async{
    print("Opening Database...");
    final String databaseDirPath = await getDatabasesPath();  
    final String databasePath = join(databaseDirPath, "bicycle_database.app");  
    _db = await openDatabase(
      databasePath, 
      onCreate: (db, version){
        return db.execute(
          "CREATE TABLE BICYCLE(id INTEGER PRIMARY KEY, brand VARCHAR(50), model VARCHAR(50), category VARCHAR(50), price REAL)"
        );
      },
      version: 1
    );
    print("Database opened successfully.");
  }

  @override
  Future<List<Map<String, Object?>>> getAll(String table, {String? where, List<Object?>? whereArgs}) async{
    // TODO: implement getAll
    List<Map<String, Object?>> bicycles = await _db.query(
      table,
      where: where,
      whereArgs: whereArgs
    );
    return bicycles;
  }

  @override
  Future<void> insert(String table, Map<String, Object?> values) async{
    // TODO: implement insert
    await _db.insert(table, values);
    print("Inserted successfully.");
  }
}