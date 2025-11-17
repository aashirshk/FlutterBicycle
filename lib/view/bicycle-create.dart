import 'package:bicycleapp/models/entities/Bicycle.dart';
import 'package:bicycleapp/view/bicycle.dart';
import 'package:bicycleapp/viewmodel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BicycleCreate extends StatefulWidget{

  final Viewmodel vm;

  const BicycleCreate({super.key, required this.vm});

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _BicycleCreateState();
  }
}


class _BicycleCreateState extends State<BicycleCreate>{

  late final RegExp reg;

  late final List<TextInputFormatter> formatters;

  TextEditingController brandController = TextEditingController();
  TextEditingController modelController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  late Bicycle bicycle;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    reg = RegExp(r"^\d*\.?\d*$");

    formatters = [
      FilteringTextInputFormatter.allow(reg)
    ];
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    brandController.dispose();
    modelController.dispose();
    categoryController.dispose();
    priceController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Create Bicycle"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 20,
          children: [
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Brand")
              ),
              controller: brandController,
            ),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Model")
              ),
              controller: modelController,
            ),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Category")
              ),
              controller: categoryController,
            ),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Price")
              ),
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(signed: false, decimal: true),
              inputFormatters: formatters,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                ElevatedButton.icon(
                  onPressed: (){
                    bicycle = Bicycle(
                      brand: brandController.text.trim(), 
                      model: modelController.text.trim(), 
                      category: categoryController.text.trim(),
                      price: double.parse(priceController.text.trim())
                    );

                    widget.vm.createBicycle("bicycle", bicycle);
                    
                  }, 
                  icon: const Icon(Icons.add),
                  label: const Text("Add"),
                ),
                ElevatedButton.icon(
                  onPressed: (){
                    Navigator.pop(context);
                  }, 
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Back"),
                )

              ],
            )
          ],
        ),
      ),
    );
  }

}