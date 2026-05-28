import 'package:flutter/material.dart';

class AddEditDeckScreen extends StatelessWidget {
  const AddEditDeckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Deck')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const TextField(
            decoration: InputDecoration(labelText: 'Deck name'),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(labelText: 'Description (optional)'),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                  child: OutlinedButton(
                      onPressed: null, child: const Text('Undo Changes'))),
              const SizedBox(width: 16),
              Expanded(
                  child: FilledButton(
                      onPressed: null, child: const Text('Save'))),
            ],
          ),
        ],
      ),
    );
  }
}