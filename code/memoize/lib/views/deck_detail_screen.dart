import 'package:flutter/material.dart';

class DeckDetailScreen extends StatelessWidget {
  final String deckTitle; // plain string for now, not a DB object
  const DeckDetailScreen({super.key, required this.deckTitle});

  static const _fakeCards = ['photosynthesis', 'mitosis', 'osmosis'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(deckTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: null, // no delete yet
            tooltip: 'Delete deck',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Practice'),
                onPressed: null, // no practice yet
                style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _fakeCards.length,
              itemBuilder: (context, i) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(_fakeCards[i],
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: null),
                      IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: null),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: null, // no add card yet
        child: const Icon(Icons.add),
      ),
    );
  }
}