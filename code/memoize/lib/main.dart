import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'database/database.dart';
import 'providers/theme_provider.dart';
import 'providers/undo_redo_provider.dart';
import 'providers/deck_provider.dart';
import 'providers/card_provider.dart';
import 'views/home_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();

  runApp(
    MultiProvider(
      providers: [
        // This provider manages the app's theme (light/dark mode).
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),

        // This provider manages the undo stack for reversible actions across the app.
        ChangeNotifierProvider(
          create: (_) => UndoProvider(),
        ),

        // [Insert Language Provider here]


        // This provider manages all deck-related database operations along with undo and redo actions.
        ChangeNotifierProxyProvider<UndoProvider, DeckProvider>(
          create: (context) => DeckProvider(
            db: db,
            undoProvider:
                Provider.of<UndoProvider>(context, listen: false),
          ),
          update: (context, undo, previous) => DeckProvider(
            db: db,
            undoProvider: undo,
          ),
        ),

        // This provider manages all card-related database operations along with undo and redo actions.
        ChangeNotifierProxyProvider<UndoProvider, CardProvider>(
          create: (context) => CardProvider(
            db: db,
            undoProvider:
                Provider.of<UndoProvider>(context, listen: false),
          ),
          update: (context, undo, previous) => CardProvider(
            db: db,
            undoProvider: undo,
          ),
        ),
      ],
      child: const MemoizeApp(),
    ),
  );
}

class MemoizeApp extends StatelessWidget {
  const MemoizeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);


    return MaterialApp(
      title: 'Memoize',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: const HomeScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF6B7AE8),
      brightness: brightness,
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isDark
                ? Colors.white.withAlpha(18)
                : Colors.black.withAlpha(18),
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        border: UnderlineInputBorder(),
        contentPadding:
            EdgeInsets.symmetric(horizontal: 0, vertical: 12),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
    );
  }
}