import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final bool isPushed;

  const ProfilePage({super.key, required this.isPushed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isPushed
          ? AppBar(
              title: const Text("Profile Page"),
              backgroundColor: Colors.orange,
            )
          : null,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 80, color: Colors.orange),
            const SizedBox(height: 20),
            const Text(
              "Ini adalah Halaman Profile",
              style: TextStyle(fontSize: 20),
            ),

            // Tombol Back muncul hanya jika halaman ini di-Push
            if (isPushed) ...[
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Back to Home"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
