import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthState extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthState() {
    _auth.authStateChanges().listen((user) {
      _email = user?.email;
      _loggedIn = user != null;
      notifyListeners();
    });
  }

  bool _loggedIn = false;
  String? _email;

  bool get isLoggedIn => _loggedIn;
  String? get email => _email;

  String? get uid => _auth.currentUser?.uid;

  void login(String email) {
    // Firebase Auth ayaa xaqiijinaya login-ka.
    // authStateChanges ayaa cusboonaysiinaya state-ka.
    _email = _auth.currentUser?.email ?? email;
    _loggedIn = _auth.currentUser != null;
    notifyListeners();
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}

final AuthState authState = AuthState();
