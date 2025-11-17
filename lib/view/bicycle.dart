import 'package:bicycleapp/viewmodel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:bicycleapp/view/bicycle-list.dart';
import 'package:bicycleapp/view/bicycle-create.dart';

class BicycleView extends StatefulWidget{
   
   final Viewmodel vm;

   const BicycleView({super.key, required this.vm});

   @override
  State<StatefulWidget> createState() {
    return _BicycleState();
  }
   
}

class _BicycleState extends State<BicycleView>{



  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bicycle-Pedia"),
        leading: const Icon(Icons.bike_scooter),
      ),
      body: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Column(
            spacing: 20,
            children: [
              ElevatedButton.icon(
                onPressed: () async{
                  await Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (_)=>
                        BicycleListView(vm: widget.vm)
                    )
                  );
                }, 
                icon: const Icon(Icons.list),
                label: const Text("List Bicycle")
              ),
              ElevatedButton.icon(
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  BicycleCreate(vm: widget.vm))
                  );
                }, 
                icon: const Icon(Icons.add),
                label: const Text("Create Bicycle")
              ),
              ElevatedButton.icon(
                onPressed: (){
                  Navigator.pushNamed(context, "/price-check");
                }, 
                icon: const Icon(Icons.attach_money),
                label: const Text("Check Price")
              )
            ],
          ),
        ),
      )
    );
  }


}