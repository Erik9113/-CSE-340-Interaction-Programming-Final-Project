import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../providers/deck_provider.dart';
class AddEditDeckScreen extends StatefulWidget {
 
  final Deck? deck;

  const AddEditDeckScreen({super.key, this.deck});

  @override
  State<AddEditDeckScreen> createState() =>
      _AddEditDeckScreenState();
}

class _AddEditDeckScreenState extends State<AddEditDeckScreen> {
 
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _titleCtrl =
        TextEditingController(text: widget.deck?.title ?? '');
    _descCtrl = TextEditingController(
        text: widget.deck?.description ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  } 
  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final deckProvider =
        Provider.of<DeckProvider>(context, listen: false);

    if (widget.deck == null) {
      await deckProvider.createDeck(
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim().isEmpty
            ? null
            : _descCtrl.text.trim(),
      );
    } else {
      await deckProvider.saveDeck(
        widget.deck!,
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim().isEmpty
            ? null
            : _descCtrl.text.trim(),
      );
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.deck != null ? 'Edit Deck' : 'New Deck',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                  labelText: 'Deck Name'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty)
                      ? 'Required'
                      : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descCtrl,
              decoration: const InputDecoration(
                  labelText: 'Description (optional)'),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}