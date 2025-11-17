// import 'package:bicycleapp/firebase_options.dart';
// import 'package:bicycleapp/wrapper.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:bicycleapp/viewmodel/viewmodel.dart';
// import 'package:bicycleapp/repository/repository.dart';
// import 'package:bicycleapp/repository/irepository.dart';
// import 'package:bicycleapp/services/database_service.dart';
// import 'package:bicycleapp/services/idummy_service.dart';
// import 'package:bicycleapp/view/bicycle.dart';
// import 'package:bicycleapp/services/idatabase_service.dart';
// import 'package:bicycleapp/view/price-check.dart';
// import 'package:provider/provider.dart';


// void main() async{
//   WidgetsFlutterBinding.ensureInitialized();
//   // DatabaseService dummydbs = IdummyService()..open();
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform
//   );
//   DatabaseService dbs =  IDatabaseservice();
//   await dbs.open();
//   Repository brepo = Irepository(dbs);
//   Viewmodel vm = Viewmodel(brepo);
//   await vm.fetchAllBicycle("bicycle");

//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget{

//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return MaterialApp(
//       routes: {
//         "/price-check": (context) => PriceCheck(vm: vm,)
//       },
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text("Bicycle-Pedia"),
//           backgroundColor: Colors.teal,
//           foregroundColor: Colors.white,
//           centerTitle: true,
//         ),
//         body: const Wrapper(),
//       )
//       // home: BicycleView(vm: vm)
//     );
//   }
// }


import 'package:bicycleapp/firebase_options.dart';
import 'package:bicycleapp/models/entities/User.dart';
import 'package:bicycleapp/services/auth_service.dart';
import 'package:bicycleapp/wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:bicycleapp/viewmodel/viewmodel.dart';
import 'package:bicycleapp/repository/repository.dart';
import 'package:bicycleapp/repository/irepository.dart';
import 'package:bicycleapp/services/database_service.dart';
import 'package:bicycleapp/services/idummy_service.dart';
import 'package:bicycleapp/view/bicycle.dart';
import 'package:bicycleapp/services/idatabase_service.dart';
import 'package:bicycleapp/view/price-check.dart';
import 'package:provider/provider.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  // DatabaseService dummydbs = IdummyService()..open();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  DatabaseService dbs =  IDatabaseservice();
  await dbs.open();
  Repository brepo = Irepository(dbs);
  Viewmodel vm = Viewmodel(brepo);
  await vm.fetchAllBicycle("bicycle");

  runApp(MyApp());
}

class MyApp extends StatelessWidget{

  final AuthService auth = AuthService();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return StreamProvider<UserModel?>.value(
      initialData: null,
      value: auth.onAuthStateChanged,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Bicycle-Pedia"),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            centerTitle: true,
          ),
          body: const Wrapper(),
        );
      }
    );
  }
}

