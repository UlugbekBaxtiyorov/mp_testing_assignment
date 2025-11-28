import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isSubmitting = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              key: const Key('emailField'),
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email required';
                }
                if (!value.contains('@')) {
                  return 'Invalid email';
                }
                return null;
              },
            ),
            TextFormField(
              key: const Key('passwordField'),
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Password required';
                }
                if (value.length < 6) {
                  return 'Password too short';
                }
                return null;
              },
            ),
            ElevatedButton(
              key: const Key('submitButton'),
              onPressed: isSubmitting
                  ? null
                  : () {
                      final isValid =
                          _formKey.currentState?.validate() ?? false;
                      if (isValid) {
                        // submit logic
                      }
                    },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
