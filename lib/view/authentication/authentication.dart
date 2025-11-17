import 'package:bicycleapp/models/entities/User.dart';
import 'package:bicycleapp/services/auth_service.dart';
import 'package:bicycleapp/view/authentication/signin.dart';
import 'package:bicycleapp/view/bicycle.dart';
import 'package:bicycleapp/viewmodel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Authetication extends StatelessWidget {

  final AuthService auth;

  final Viewmodel vm;

  const Authetication({super.key, required this.auth, required this.vm});


  @override
  Widget build(BuildContext context) {

    return SignIn(auth: auth,);
  }
}