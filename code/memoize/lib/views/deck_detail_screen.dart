import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart' as db;
import '../providers/card_provider.dart';
import '../providers/deck_provider.dart';
import '../providers/app_models.dart';
import 'package:memoize/views/add_edit_card_screen.dart';
import 'package:memoize/views/practice_screen.dart';

class DeckDetailScreen extends StatelessWidget {
 
  final db.Deck deck;

  const DeckDetailScreen({super.key, required this.deck});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deckProvider =
        Provider.of<DeckProvider>(context, listen: false);
    final cardProvider = Provider.of<CardProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(deck.title),
        actions: [
          IconButton(
            tooltip: 'Delete Deck',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Delete Deck?'),
                  content: const Text(
                      'All cards in this deck will also be deleted.'),
                  actions: [
                    TextButton(
                      onPressed: () =>
                          Navigator.pop(ctx, false),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () =>
                          Navigator.pop(ctx, true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );

              if (confirmed == true && context.mounted) {
                await deckProvider.deleteDeck(deck);
                if (context.mounted) Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: StreamBuilder<List<db.Card>>(
        stream: cardProvider.watchCardsForDeck(deck.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final cards = snapshot.data ?? [];
          if (cards.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.style_outlined,
                      size: 64,
                      color: theme.colorScheme.primary
                          .withAlpha(100),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No cards yet.\nTap + to add your first card.',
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
          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Practice'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 14),
                    ),
                    onPressed: () async {
                      final cwds = await cardProvider
                          .getCardsWithDefinitions(deck.id);
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PracticeScreen(
                              cards: cwds,
                              deck: deck,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cards.length,
                  itemBuilder: (ctx, i) =>
                      _CardTile(card: cards[i], deck: deck),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add Card',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                AddEditCardScreen(deckId: deck.id),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
 
  final db.Card card;

  final db.Deck deck;

  const _CardTile({required this.card, required this.deck});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardProvider =
        Provider.of<CardProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(
          card.term,
          style: theme.textTheme.bodyLarge
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: (card.hint != null && card.hint!.isNotEmpty)
            ? Text(
                'Hint: ${card.hint!}',
                style: theme.textTheme.bodySmall
                    ?.copyWith(fontStyle: FontStyle.italic),
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Edit',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditCardScreen(
                    deckId: deck.id,
                    card: card,
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Card?'),
                    content: const Text(
                        'This card will be permanently removed.'),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(ctx, false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () =>
                            Navigator.pop(ctx, true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );

                if (confirmed == true && context.mounted) {
                  final defs = await cardProvider.db
                      .getDefinitionsForCard(card.id);
                  final cwd = CardWithDefinitions(
                    card: card,
                    definitions: defs,
                  );
                  await cardProvider.deleteCard(cwd);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}