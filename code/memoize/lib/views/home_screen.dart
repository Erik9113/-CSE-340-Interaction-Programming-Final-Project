import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:memoize/providers/language_provider.dart';
import 'package:memoize/providers/theme_provider.dart';

// Copy format for when to put text in either language
// languageProvider.isChinese ? 'chin' : 'eng'
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // (FOR TESTING PURPOSES, DRIFT NOT IMPLEMENTED)
  static const _fakeDecks = ['Data Structures', 'Pokemon', 'Teamfight Tactics'];

  // Added all buttons to implement functionality to it but is set to null currently. (Will delete/modify later)
  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return Scaffold(
              appBar: AppBar(
                title: const Text('Memoize',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22)),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.translate),
                    onPressed: () => languageProvider.toggleLanguage(),
                    tooltip: languageProvider.isChinese ? '切换语言' : 'Change language',
                  ),
                  IconButton(
                    // Shorthand for if currently dark mode use the light mode icon 
                    icon: Icon(themeProvider.isDark ? Icons.light_mode : Icons.dark_mode_outlined),
                    onPressed: () => themeProvider.toggleTheme(),
                    tooltip: languageProvider.isChinese ? '切换主题' : 'Toggle theme',         
                  ),
                ],
              ),
              body: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _fakeDecks.length,
                itemBuilder: (context, i) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(_fakeDecks[i],
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: null,
                  ),
                ),
              ),
              floatingActionButton: FloatingActionButton.extended(
                onPressed: null,
                icon: const Icon(Icons.add),
                label: Text(languageProvider.isChinese ? '新牌组' : 'New Deck'),
              ),
            );
          },
        );
      },
    );
  }
}