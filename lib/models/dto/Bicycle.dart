import 'package:bicycleapp/models/base.dart';
import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/filters_dto/bicycle_filters.dart';

class MBicycle {
  int? id;
  final String brand;
  final String model;
  final String category;
  final double price;

  MBicycle({
    this.id,
    required this.brand, 
    required this.model,
    required this.category,
    required this.price
  });

  Map<String,Object?> toMap(){
    return {"id": id, "brand": brand, "model": model, "category": category, "price": price};
  }

  factory MBicycle.fromMap(Map<String, Object?> bicycle){
    return MBicycle(
      id: (bicycle["id"] as num).toInt(),
      brand: bicycle["brand"] as String, 
      model: bicycle["model"] as String, 
      category: bicycle["category"] as String, 
      price: (bicycle["price"] as num).toDouble()
    );
  }

  Bicycle toEntity(){
    return Bicycle(
      id: id, brand: brand, model: model, category: category, price: price
    );
  }

  factory MBicycle.fromEntity(Base bicycle){
    return MBicycle(
      id: bicycle.id,
      brand: bicycle.brand!, 
      model: bicycle.model!,
      category: bicycle.category!, 
      price: bicycle.price!
    );
  }

  @override
  String toString() {
    return toMap().toString();
  }

}