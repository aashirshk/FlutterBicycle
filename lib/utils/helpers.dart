import 'package:bicycleapp/models/base.dart';
import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/dto/Bicycle.dart';
import 'package:bicycleapp/models/filters_dto/bicycle_filters.dart';


List<Map<String, Object?>> distinctBy(List<Base> objects, String by){

  List<Map<String, Object?>> objectMaps = objects.map((object)=> 
    MBicycle.fromEntity(object).toMap()
  ).toList();

  Set seen = {};

  List<Map<String, Object?>> filtered = [];

  for(var obj in objectMaps){
    if(!seen.contains(obj[by])){
      seen.add(obj[by]);
      filtered.add(obj);
    }
  }

  return filtered;


} 