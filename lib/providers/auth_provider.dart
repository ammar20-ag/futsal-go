import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthProvider extends ChangeNotifier {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final GoogleSignIn _googleSignIn =
      GoogleSignIn();

  User? _user;

  User? get user => _user;

  AuthProvider() {
    _user = _auth.currentUser;
  }

Future<void> signIn() async {
  try {
    print("Mulai login Google");

    final googleUser =
        await _googleSignIn.signIn();

    if (googleUser == null) {
      print("Login dibatalkan user");
      return;
    }

    print("Google User: ${googleUser.email}");

    final googleAuth =
        await googleUser.authentication;

    final credential =
        GoogleAuthProvider.credential(
      accessToken:
          googleAuth.accessToken,
      idToken:
          googleAuth.idToken,
    );

    final result =
        await _auth.signInWithCredential(
      credential,
    );

    _user = result.user;

    print("LOGIN BERHASIL");
    print(_user?.email);

    notifyListeners();

  } catch (e) {
    print("ERROR LOGIN:");
    print(e);
  }
}

  Future<void> signOut() async {

    await _googleSignIn.signOut();

    await _auth.signOut();

    _user = null;

    notifyListeners();
  }
}