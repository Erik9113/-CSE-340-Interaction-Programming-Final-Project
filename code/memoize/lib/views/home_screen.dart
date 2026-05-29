import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:memoize/providers/theme_provider.dart';

import 'package:memoize/database/database.dart' as db;
import 'package:memoize/providers/deck_provider.dart';
import 'deck_detail_screen.dart';
import 'add_edit_deck_screen.dart';

// This is the main screen of our flashcard app Memoize.
// It shows a list of all decks a user has made. From here, users can navigate to individual deck details or create a new deck.
// Also can toggle Light and Dark Mode from this screen along with changing the language of the UI.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This is where we retrive the theme, themeProvider, and deckProvider from the context using a Provider.
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final deckProvider = Provider.of<DeckProvider>(context);
    // The Scaffold widget provides the basic visual layout structure for the screen, including an AppBar, body, and a floating action button.
    // The AppBar contains the title of the app and an action button to toggle between light and dark themes.
    // Along with a button to toggle the language of the UI.
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Memoize',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22),
        ),
        actions: [
          IconButton(
            tooltip: themeProvider.isDark
                ? 'Switch to Light Mode'
                : 'Switch to Dark Mode',
            icon: Icon(
              themeProvider.isDark
                  ? Icons.wb_sunny_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () => themeProvider.toggleTheme(),
          ),
        ],
      ),
      body: StreamBuilder<List<db.Deck>>(
        stream: deckProvider.watchAllDecks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final decks = snapshot.data ?? [];
          // This is the UI that is shown when there are no decks created yet.
          if (decks.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.layers_outlined,
                      size: 64,
                      color: theme.colorScheme.primary.withAlpha(100),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No decks yet.\nTap + to create a new deck.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface
                            .withAlpha(150),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 12),
            child: ListView.builder(
              itemCount: decks.length,
              itemBuilder: (ctx, i) => _DeckCard(deck: decks[i]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => const AddEditDeckScreen()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('New Deck'),
      ),
    );
  }
}





class _DeckCard extends StatelessWidget {
  final db.Deck deck;

  const _DeckCard({required this.deck});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DeckDetailScreen(deck: deck),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deck.title,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    if (deck.description != null &&
                        deck.description!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        deck.description!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withAlpha(140),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit Deck',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddEditDeckScreen(deck: deck),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}