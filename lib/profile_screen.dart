import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onLogout;
  const ProfileScreen({Key? key, required this.onLogout}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            const Text('Welcome to SnackChef!', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: onLogout,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
