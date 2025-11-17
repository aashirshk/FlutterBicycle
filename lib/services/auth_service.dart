import 'package:bicycleapp/models/entities/User.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  AuthService._private();

  static AuthService? _instance;

  factory AuthService(){
    return _instance ??= AuthService._private();
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;

  
  UserModel? _userFromFirebase(User? user){
    if(user != null){
      return UserModel(uid: user.uid);
    }
    else {
      return null;
    }
  }

  Stream<UserModel?> get onAuthStateChanged{
    return _auth.authStateChanges().map(_userFromFirebase);
  }


  Future signInAnonymously() async{
    try{
      UserCredential result = await _auth.signInAnonymously();
      User? user = result.user;

      return _userFromFirebase(user);
    }
    catch(e){
      throw Exception(e);
    }
  } 

}
