import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/filters_dto/bicycle_filters.dart';

abstract class Repository {

  Future<List<Bicycle>> getAll(String table);

  Future<void> insert(String table, Bicycle bicycle);

  Future<List<BicycleFilter>> searchPrice(String table, BicycleFilter bicyclefilter);


}