import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/models/filters_dto/bicycle_filters.dart';
import 'package:bicycleapp/utils/helpers.dart';
import 'package:bicycleapp/viewmodel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:bicycleapp/models/dto/Bicycle.dart';

class PriceCheck extends StatefulWidget{

  final Viewmodel vm;

  const PriceCheck({super.key, required this.vm});
  
  @override
  State<PriceCheck> createState() {
    // TODO: implement createState
    return _PriceCheckState();
  }

}

class _PriceCheckState extends State<PriceCheck>{

  // String? selectedValue = "123";

  late BicycleFilter bicycle;

  late List<BicycleFilter> filteredresult;

  bool brandSelected = false;

  String? price;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.vm.fetchAllBicycle("bicycle");
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text("Check Price"),
        centerTitle: true,
        actions: const [
          Icon(Icons.attach_money)
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child:  Column(
            spacing: 20,
            children: [
              DropdownMenu(
                label: const Text("Brand"),
                // initialSelection: selectedValue,
                width: 310,
                dropdownMenuEntries: branddropdownMenuEntries,
                onSelected: (value) async => {
                  bicycle = BicycleFilter(brand: value),
                  filteredresult = await widget.vm.searchPrice("bicycle", bicycle),
                  setState(() {
                    brandSelected = true;
                  }),
                },
              ),
              if(brandSelected) DropdownMenu(
                width: 310,
                label: const Text("Model"),
                // initialSelection: selectedValue,
                dropdownMenuEntries: modelDropDownEntries,
                onSelected: (value) => bicycle.model = value,
              ),
              if(brandSelected) DropdownMenu(
                width: 310,
                label: const Text("Category"),
                // initialSelection: selectedValue,
                dropdownMenuEntries: categoryDropDownEntries,
                onSelected: (value) => bicycle.category = value,
              ),
              if(brandSelected) ElevatedButton.icon(
                onPressed: () async{
                  List<BicycleFilter> result = await widget.vm.searchPrice("bicycle", bicycle);
                  setState(() {
                    price = result[0].price.toString();
                  });
                }, 
                label: const Text("Check Price")
              ),

              if(price != null) Text(
                "The price is $price"
              )
              
            ],
          ),
        ),
      ),
    );
  }

  List<DropdownMenuEntry<String>> get branddropdownMenuEntries{

    List<Map<String, Object?>> distinctBicycleByBrand = distinctBy(widget.vm.bicycles, "brand");
    print("distinct");
    print(distinctBicycleByBrand);

    List<DropdownMenuEntry<String>> items = distinctBicycleByBrand.map((bicycle) =>
      DropdownMenuEntry(value: bicycle["brand"].toString(), label: (bicycle["brand"] ?? "").toString())
    ).toList();
    
    // [
    //   const DropdownMenuEntry(value: "BMW-New", label: "BMW-New"),
    // ];

    return items;
  }

  List<DropdownMenuEntry<String?>> get modelDropDownEntries{

    List<Map<String, Object?>> distinctModel = distinctBy(filteredresult, "model");

    List<DropdownMenuEntry<String?>> models = distinctModel.map((result) =>
      DropdownMenuEntry(value: result["model"].toString(), label: (result["model"] ?? "").toString())
    ).toList();

    return models;
  }

  List<DropdownMenuEntry<String?>> get categoryDropDownEntries{
    List<Map<String, Object?>> distinctCategory = distinctBy(filteredresult, "category");
    
    List<DropdownMenuEntry<String?>> models = distinctCategory.map((result) =>
      DropdownMenuEntry(value: result["category"].toString(), label: (result["category"] ?? "").toString())
    ).toList();

    return models;
  }


}