import 'package:bicycleapp/viewmodel/viewmodel.dart';
import 'package:flutter/material.dart';


class BicycleListView extends StatefulWidget{

  final Viewmodel vm;

  const BicycleListView({super.key, required this.vm});

  @override
  State<StatefulWidget> createState() => _BicycleListViewState();

}


class _BicycleListViewState extends State<BicycleListView>{

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.vm.fetchAllBicycle("bicycle");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("List Bicycle"),
      ),
      body: Column(
        spacing: 20,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
                columns: _createColumns(), 
                rows: _createRows(),  
                columnSpacing: 30,          
            ),
          ),        
          ElevatedButton.icon(
            onPressed: (){
              Navigator.pop(context);
            }, 
            icon: const Icon(Icons.arrow_back),
            label: const Text("Back"))
        ],
      )
    );
  }

  List<DataColumn> _createColumns(){
    return [
      const DataColumn(label: Text("ID")),
      const DataColumn(label: Text("BRAND")),
      const DataColumn(label: Text("MODEL")),
      const DataColumn(label: Text("CATEGORY")),
      const DataColumn(label: Text("PRICE"), numeric: true),
      const DataColumn(label: Expanded(child: Center(child: Text("ACTION"),)),)
    ];
  }

  List<DataRow> _createRows(){
    return widget.vm.bicycles.map((bicycle) =>
      DataRow(cells: [
        DataCell(Text(bicycle.id.toString().trim())),
        DataCell(Text(bicycle.brand.toString().trim())),
        DataCell(Text(bicycle.model.toString().trim())),
        DataCell(Text(bicycle.category.toString().trim())),
        DataCell(Text(bicycle.price.toString().trim())),
        DataCell(
          Row(
            spacing: 10,
            children: [
              ElevatedButton.icon(onPressed: (){}, label: const Text("Edit")),
              ElevatedButton.icon(onPressed: (){}, label: const Text("Delete"))
            ],
          )
        ),
      ])
    ).toList();

  }
}