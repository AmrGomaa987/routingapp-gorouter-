import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Home Page'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                context.go('/about');
              },
              child: const Text('Go to About (context.go)'),
            ),
            ElevatedButton(
              onPressed: () {
                context.push('/profile/42?tab=posts');
              },
              child: const Text('Push Profile 42 (context.push)'),
            ),
          ],
        ),
      ),
    );
  }
}

