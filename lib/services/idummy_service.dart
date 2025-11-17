import 'package:bicycleapp/services/database_service.dart';

class IdummyService extends DatabaseService{

  List<Map<String, Object?>> bicycles = [
      {
        "id": 1,
        "brand": "Scott",
        "model": "Hybrid",
        "category": "Category1",
        "price": 123
      },
      {
        "id": 2,
        "brand": "Scott13",
        "model": "Hybrid1",
        "category": "Category2",
        "price": 1200
      }
    ];

  @override
  Future<void> open() async{
    // TODO: implement open
    print("Database is opened...");
  }

  @override
  Future<List<Map<String, Object?>>> getAll(String table, {String? where, List<Object?>? whereArgs}) async{
    print("Listing");
    print(bicycles);
    return bicycles;
  }

  @override
  Future<void> insert(String table, Map<String, Object?> values) async{
    // TODO: implement insert
    print("Dummy values inserting...");
    int id = bicycles.length + 1;
    values["id"] = id;
    bicycles.add(values);
    print(bicycles);
    print("Dummy values inserted...");

  }

}