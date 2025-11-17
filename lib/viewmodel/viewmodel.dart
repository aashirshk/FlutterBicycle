import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/filters_dto/bicycle_filters.dart';
import 'package:bicycleapp/repository/repository.dart';
import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/dto/bicycle.dart';
import 'package:collection/collection.dart';


class Viewmodel {

  final Repository repo;

  Viewmodel(this.repo);

  List<Bicycle> _bicycles = [];


  Future<void> fetchAllBicycle(String table) async{
    _bicycles = await repo.getAll(table);
  }

  List<Bicycle> get bicycles => _bicycles;

  Future<void> createBicycle(String table, Bicycle bicycle) async{
    // await repo.insert(table, bicycle)
    await repo.insert(table, bicycle);
    await fetchAllBicycle(table);
  }


  Future<List<BicycleFilter>> searchPrice(String table, BicycleFilter bicycle) async{
    List<BicycleFilter> b = await repo.searchPrice(table, bicycle);
    return b;
  }


}