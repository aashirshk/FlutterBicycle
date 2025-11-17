import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/filters_dto/bicycle_filters.dart';
import 'package:bicycleapp/repository/repository.dart';
import 'package:bicycleapp/services/database_service.dart';
import 'package:bicycleapp/models/dto/Bicycle.dart';

class Irepository extends Repository {

  late final DatabaseService dbs;

  Irepository(this.dbs);

  @override
  Future<List<Bicycle>> getAll(String table) async{
    List<Map<String, Object?>> bicycles = await dbs.getAll(table);
    return bicycles.map((bicycle) => MBicycle.fromMap(bicycle).toEntity()).toList();
  }

  @override
  Future<void> insert(String table, Bicycle bicycle) async{
    // TODO: implement insert
    Map<String, Object?> bicycleMap = MBicycle.fromEntity(bicycle).toMap();
    await dbs.insert(table, bicycleMap);
  }

  @override
  Future<List<BicycleFilter>> searchPrice(String table, BicycleFilter bicycle) async{
    Map<String, Object?> searchValue = BicycleFilter.fromEntityFilter(bicycle).toMap();
    List<String> where = [];
    List<Object?> whereArgs = [];

    searchValue.forEach((key, value) {
      where.add('$key=?');
      whereArgs.add(value);
    });

    String wherestr = where.join(' AND ');

    List<Map<String, Object?>> filteredValue = await dbs.getAll(table, where: wherestr, whereArgs: whereArgs);
    
    return filteredValue.map((v) => BicycleFilter.fromMapFilter(v).toEntity()).toList();
  }
}