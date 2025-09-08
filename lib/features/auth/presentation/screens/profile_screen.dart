import 'package:flutter/material.dart';
import 'package:login_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:login_app/features/auth/presentation/screens/login_screen.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    final user = auth.user ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: user['picture'] != null
                  ? NetworkImage(user['picture'])
                  : null,
              child: user['picture'] == null
                  ? const Icon(Icons.person, size: 40)
                  : null,
            ),
            const SizedBox(height: 16),
            Text("Welcome, ${user['name'] ?? user['email']}"),
            Text("Email: ${user['email']}"),
          ],
        ),
      ),
    );
  }
}