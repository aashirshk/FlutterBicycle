import 'package:bicycleapp/models/base.dart';

class Bicycle implements Base{
  @override final int? id;
  @override final String brand;
  @override final String model;
  @override String category;
  @override final double price;

  Bicycle({
    this.id,
    required this.brand, 
    required this.model,
    required this.category,
    required this.price
  });

  @override
  String toString() {
    // TODO: implement toString
    // if(id != null){
    //   return '{id: $id, brand: $brand, model: $model, category: $category, price: $price}';
    // }
    // return '{brand: $brand, model: $model, category: $category, price: $price}';

    return id != null ? '{id: $id, brand: $brand, model: $model, category: $category, price: $price}' : '{brand: $brand, model: $model, category: $category, price: $price}';

  }
}

