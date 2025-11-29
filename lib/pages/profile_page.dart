import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatelessWidget {
  final String userId;
  final String tab;

  const ProfilePage({
    super.key,
    required this.userId,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile $userId')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Profile for user: $userId'),
            const SizedBox(height: 8),
            Text('Active tab (from query param): $tab'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                context.go('/about');
              },
              child: const Text('Go to About (replace)'),
            ),
            ElevatedButton(
              onPressed: () {              
                  
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/');
                }
              },
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}

