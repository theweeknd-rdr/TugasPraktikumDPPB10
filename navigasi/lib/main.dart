import 'package:flutter/material.dart';
// Import semua halaman dari folder pages
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      initialRoute: '/',
      // Definisi Named Routes
      routes: {
        '/': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(isPushed: true),
        '/settings': (context) => const SettingsPage(isPushed: true),
      },
    );
  }
}
