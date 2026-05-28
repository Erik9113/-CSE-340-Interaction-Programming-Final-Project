import 'package:flutter/material.dart';

import 'views/home_screen.dart';

import 'package:memoize/providers/theme_provider.dart';
import 'package:memoize/providers/language_provider.dart';
import 'package:provider/provider.dart';


// import 'package:memoize/database/database.dart';


void main() {

  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MemoizeApp());
}

class MemoizeApp extends StatelessWidget {
  const MemoizeApp({super.key});

  @override
  Widget build(BuildContext context) {
  return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) => MaterialApp(
        title: 'Memoize',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF6B7AE8),
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF6B7AE8),
          brightness: Brightness.dark,
        ),
        themeMode: themeProvider.themeMode,
        home: const HomeScreen(),
        ),
      ),
    );
  }
}