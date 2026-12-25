import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();

  /// Creates a new account. Returns null on success,
  /// or an English error message on failure.
  static Future<String?> register(String email, String password) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'This email is already registered.';
        case 'invalid-email':
          return 'Please enter a valid email.';
        case 'weak-password':
          return 'Password must be at least 6 characters.';
        case 'operation-not-allowed':
          return 'Email/Password sign-in is not enabled in Firebase.';
        case 'network-request-failed':
          return 'No internet connection.';
        default:
          return 'Could not create the account. Please try again.';
      }
    }
  }
}
