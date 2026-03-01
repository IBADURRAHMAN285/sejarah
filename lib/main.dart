import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/library_page.dart';
import 'pages/admin_page.dart';

void main() {
  runApp(const JejakSejarahApp());
}

class JejakSejarahApp extends StatelessWidget {
  const JejakSejarahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jejak Sejarah',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/login': (context) => const LoginPage(),
        '/library': (context) => const LibraryPage(),
        '/admin': (context) => const AdminPage(),
      },
    );
  }
}
