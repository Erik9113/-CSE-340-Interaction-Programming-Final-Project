import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // (FOR TESTING PURPOSES, DRIFT NOT IMPLEMENTED)
  static const _fakeDecks = ['Data Structures', 'Pokemon', 'Teamfight Tactics'];

  // Added all buttons to implement functionality to it but is set to null currently. (Will delete/modify later)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memoize',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22)),
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: null,
            tooltip: 'Change language',
          ),
          IconButton(
            icon: const Icon(Icons.dark_mode_outlined),
            onPressed: null,
            tooltip: 'Toggle theme',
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
        label: const Text('New Deck'),
      ),
    );
  }
}