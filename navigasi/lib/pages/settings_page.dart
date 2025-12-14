import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final bool isPushed;

  const SettingsPage({super.key, required this.isPushed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isPushed
          ? AppBar(
              title: const Text("Settings Page"),
              backgroundColor: Colors.green,
            )
          : null,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.settings, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              "Ini adalah Halaman Settings",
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
