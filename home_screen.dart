import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    // go_router сам вернёт на /auth
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () => context.go('/home/profile'),
            icon: const Icon(Icons.person),
          ),
          IconButton(
            onPressed: _signOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('UID: ${user.uid}'),
            const SizedBox(height: 8),
            Text('Email: ${user.email ?? "-"}'),
            const SizedBox(height: 8),
            Text('Display name: ${user.displayName ?? "-"}'),
            const SizedBox(height: 8),
            Text('Photo URL: ${user.photoURL ?? "-"}'),
          ],
        ),
      ),
    );
  }
}
