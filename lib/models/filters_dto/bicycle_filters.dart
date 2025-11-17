import 'package:bicycleapp/models/base.dart';
import 'package:flutter/foundation.dart';

class BicycleFilter implements Base{
  @override int? id;
  @override String? brand;
  @override String? model;
  @override String? category;
  @override double? price;

  BicycleFilter({
    this.id,
    this.brand,
    this.model,
    this.category,
    this.price
  });

  factory BicycleFilter.fromEntityFilter(BicycleFilter bicyclefilter){
    return BicycleFilter(
      id: bicyclefilter.id,
      brand: bicyclefilter.brand,
      model: bicyclefilter.model,
      category: bicyclefilter.category,
      price: bicyclefilter.price
    );
  }

  factory BicycleFilter.fromMapFilter(Map<String, Object?> bicyclefilter){
    return BicycleFilter(
      id: (bicyclefilter["id"] as num).toInt(),
      brand: bicyclefilter["brand"].toString(),
      model:  bicyclefilter["model"].toString(),
      category: bicyclefilter["category"].toString(),
      price: (bicyclefilter["price"] as num).toDouble()
    );
  }

  Map<String, Object?> toMap(){
    return {
      if(id != null) "id": id,
      if(brand != null) "brand": brand,
      if(model != null) "model": model,
      if(category != null) "category": category,
      if(price != null) "price": price
    };
  }

  BicycleFilter toEntity(){
    return BicycleFilter(
      id: id,
      brand: brand,
      model: model,
      category: category,
      price: price
    );
  }

  @override
  String toString() {
    return toMap().toString();
  }
}