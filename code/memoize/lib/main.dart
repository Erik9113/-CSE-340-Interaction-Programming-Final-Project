import 'package:flutter/material.dart';
import 'views/home_screen.dart';

void main() {
  runApp(const MemoizeApp());
}

class MemoizeApp extends StatelessWidget {
  const MemoizeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memoize',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6B7AE8),
      ),
      home: const HomeScreen(),
    );
  }
}