import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/auth_service.dart';

Future<void> showRegisterDialog(BuildContext context) async {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  await showDialog(
    context: context,
    builder: (ctx) {
      bool loading = false;
      String? error;

      return StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text(
            'Create Account',
            style: TextStyle(color: AppColors.textLight),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: AppColors.textLight),
                decoration: const InputDecoration(hintText: 'Email'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passCtrl,
                obscureText: true,
                style: const TextStyle(color: AppColors.textLight),
                decoration: const InputDecoration(
                  hintText: 'Password (at least 6 characters)',
                ),
              ),
              if (error != null) ...[
                const SizedBox(height: 12),
                Text(
                  error!,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 13),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: loading ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: loading
                  ? null
                  : () async {
                      setState(() {
                        loading = true;
                        error = null;
                      });
                      final err = await AuthService.register(
                        emailCtrl.text,
                        passCtrl.text,
                      );
                      if (err == null) {
                        if (ctx.mounted) Navigator.pop(ctx);
                      } else {
                        setState(() {
                          loading = false;
                          error = err;
                        });
                      }
                    },
              child: loading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Create'),
            ),
          ],
        ),
      );
    },
  );

  emailCtrl.dispose();
  passCtrl.dispose();
}
