class User {
  final String uid;
  final String email;
  final String password;
  final String username;

  const User({required this.uid, required this.email, required this.password, required this.username});

  Map<String, Object?> toMap(){
    return {
      "uid": uid,
      "email": email,
      "password": password,
      "username": username
    };
  }
}