import 'dart:async';

import 'package:flutter/material.dart';

// Mock auth flow to keep the app runnable without Firebase setup.
// Replace this widget with a real Firebase implementation when configs are added.
class FirebaseLoginScreen extends StatefulWidget {
  const FirebaseLoginScreen({super.key});

  @override
  State<FirebaseLoginScreen> createState() => _FirebaseLoginScreenState();
}

class _FirebaseLoginScreenState extends State<FirebaseLoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final StreamController<String?> _authState = StreamController.broadcast();
  String? _error;

  @override
  void dispose() {
    _authState.close();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _error = null);
    final email = _email.text.trim();
    final password = _password.text;
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (email.isEmpty || password.length < 6) {
      setState(() => _error = 'Enter valid email and 6+ char password');
      return;
    }
    _authState.add(email);
  }

  void _logout() => _authState.add(null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Login (Mock)')),
      body: StreamBuilder<String?>(
        stream: _authState.stream,
        initialData: null,
        builder: (context, snapshot) {
          final user = snapshot.data;
          if (user == null) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _email,
                    decoration: const InputDecoration(labelText: 'Email'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password'),
                  ),
                  const SizedBox(height: 12),
                  if (_error != null)
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 8),
                  ElevatedButton(onPressed: _login, child: const Text('Login')),
                  const SizedBox(height: 16),
                  const Text(
                    'Note: This screen uses a mock auth to remain runnable.\n'
                    'Add Firebase later (firebase_core, firebase_auth).',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Logged in as: $user'),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: _logout, child: const Text('Logout')),
              ],
            ),
          );
        },
      ),
    );
  }
}


