import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
