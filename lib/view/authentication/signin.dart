import 'package:bicycleapp/services/auth_service.dart';
import 'package:flutter/material.dart';

class SignIn extends StatelessWidget {

  final AuthService auth;

  const SignIn({super.key, required this.auth});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton.icon(
        onPressed: () async{
          await auth.signInAnonymously();
        }, 
        label: const Text("Sign In")
      ),
    );
  }
}