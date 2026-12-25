import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'register_dialog.dart';
import '../app_theme.dart';
import '../data/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;

    final email = _email.text.trim();
    final password = _password.text;

    if (email.isEmpty || !email.contains('@')) {
      _showMessage('Please enter a valid email.');
      return;
    }

    if (password.length < 6) {
      _showMessage('Password must be at least 6 characters.');
      return;
    }

    setState(() => _loading = true);

    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!mounted) return;

      authState.login(credential.user!.email!);

      await checkAdmin();
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case 'user-not-found':
          message = 'Account not found.';
          break;
        case 'wrong-password':
        case 'invalid-credential':
          message = 'Wrong email or password.';
          break;
        case 'invalid-email':
          message = 'Please enter a valid email.';
          break;
        case 'user-disabled':
          message = 'This account has been disabled.';
          break;
        case 'too-many-requests':
          message = 'Too many attempts. Please try again later.';
          break;
        default:
          message = e.message ?? 'Login failed.';
      }

      _showMessage(message);
    } catch (e) {
      _showMessage('An error occurred: $e');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> checkAdmin() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('No user is logged in');
      return;
    }

    final token = await user.getIdTokenResult(true);
    debugPrint('Admin claim: ${token.claims?['admin']}');
  }

  Future<void> _resetPassword() async {
    final email = _email.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      _showMessage('Please enter a valid email first.');
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      _showMessage('Password reset email has been sent.');
    } on FirebaseAuthException catch (e) {
      _showMessage(e.message ?? 'Could not send the email.');
    }
  }

  InputDecoration _decoration(String hint, IconData icon) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.gold.withOpacity(0.5)),
    );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textMuted),
      prefixIcon: Icon(icon, color: AppColors.gold),
      filled: true,
      fillColor: AppColors.surface,
      border: border,
      enabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.gold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'V',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 64,
                      fontFamily: 'serif',
                    ),
                  ),
                  const Text(
                    'VALORA',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 24,
                      letterSpacing: 6,
                      fontFamily: 'serif',
                    ),
                  ),
                  const Text(
                    'PERFUME',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Smell Luxury. Feel Elegance.',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'WELCOME TO VELORA',
                    style: TextStyle(
                      color: AppColors.textLight,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 40),

                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    enabled: !_loading,
                    style: const TextStyle(color: AppColors.textLight),
                    decoration: _decoration('Email', Icons.email_outlined),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller: _password,
                    obscureText: _obscure,
                    enabled: !_loading,
                    style: const TextStyle(color: AppColors.textLight),
                    decoration: _decoration('Password', Icons.lock_outline)
                        .copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.gold,
                            ),
                            onPressed: () {
                              setState(() => _obscure = !_obscure);
                            },
                          ),
                        ),
                    onSubmitted: (_) => _submit(),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _submit,
                      child: _loading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('LOGIN'),
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextButton(
                    onPressed: _loading ? null : _resetPassword,
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(color: AppColors.gold),
                    ),
                  ),

                  TextButton(
                    onPressed: _loading
                        ? null
                        : () => showRegisterDialog(context),
                    child: const Text(
                      'No account? Create one',
                      style: TextStyle(color: AppColors.gold),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Enter your email and password to sign in.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
