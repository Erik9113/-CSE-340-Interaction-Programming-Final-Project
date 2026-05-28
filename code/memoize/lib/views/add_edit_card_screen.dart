import 'package:flutter/material.dart' hide Card;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../providers/card_provider.dart';
import '../dictionary/dictionary_api.dart';
class AddEditCardScreen extends StatefulWidget {
 
  final int deckId;

  final Card? card;

  const AddEditCardScreen({
    super.key,
    required this.deckId,
    this.card,
  });

  @override
  State<AddEditCardScreen> createState() =>
      _AddEditCardScreenState();
}

class _AddEditCardScreenState extends State<AddEditCardScreen> {
 
  final _formKey = GlobalKey<FormState>();

 
  late final TextEditingController _termCtrl;

 
  late final TextEditingController _hintCtrl;

  late List<TextEditingController> _defCtrls;
 
  bool _isFetching = false;

  @override
  void initState() {
    super.initState();
    _termCtrl =
        TextEditingController(text: widget.card?.term ?? '');
    _hintCtrl =
        TextEditingController(text: widget.card?.hint ?? '');

    _defCtrls = [TextEditingController()];

    if (widget.card != null) _loadExistingDefinitions();
  }
 
  Future<void> _loadExistingDefinitions() async {
    final cardProvider =
        Provider.of<CardProvider>(context, listen: false);
    final defs = await cardProvider.db
        .getDefinitionsForCard(widget.card!.id);

    if (!mounted) return;

    setState(() {
      for (final c in _defCtrls) {
        c.dispose();
      }
      _defCtrls = defs
          .map((d) => TextEditingController(text: d.content))
          .toList();

      if (_defCtrls.isEmpty) _defCtrls = [TextEditingController()];
    });
  }

  @override
  void dispose() {
    _termCtrl.dispose();
    _hintCtrl.dispose();
    for (final c in _defCtrls) {
      c.dispose();
    }
    super.dispose();
  }

 
  Future<void> _fetchDefinitions() async {
    final word = _termCtrl.text.trim();
    if (word.isEmpty) return;

    setState(() => _isFetching = true);

    final defs = await DictionaryAPI.fetchDefinitions(word);

    if (!mounted) return;
    setState(() => _isFetching = false);

    if (defs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No definitions found.')),
      );
      return;
    }

    _showDefinitionPicker(defs);
  }
 
  void _showDefinitionPicker(List<String> defs) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (_, scrollCtrl) => ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Select a definition to add',
              style: TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 12),
            ...defs.map(
              (d) => ListTile(
                title: Text(d),
                trailing:
                    const Icon(Icons.add_circle_outline),
                onTap: () {
                  setState(() => _defCtrls
                      .add(TextEditingController(text: d)));
                  Navigator.pop(ctx);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
 
  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final defs = _defCtrls
        .map((c) => c.text.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    if (defs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please add at least one definition.')),
      );
      return;
    }

    final cardProvider =
        Provider.of<CardProvider>(context, listen: false);

    if (widget.card == null) {
      await cardProvider.createCard(
        deckId: widget.deckId,
        term: _termCtrl.text.trim(),
        hint: _hintCtrl.text.trim().isEmpty
            ? null
            : _hintCtrl.text.trim(),
        definitions: defs,
      );
    } else {
      await cardProvider.saveCard(
        widget.card!,
        term: _termCtrl.text.trim(),
        hint: _hintCtrl.text.trim().isEmpty
            ? null
            : _hintCtrl.text.trim(),
        definitions: defs,
      );
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.card != null ? 'Edit Card' : 'Add Card',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            TextFormField(
              controller: _termCtrl,
              decoration: InputDecoration(
                labelText: 'Word',
                suffixIcon: _isFetching
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2),
                        ),
                      )
                    : IconButton(
                        tooltip: 'Look up definitions',
                        icon: const Icon(Icons.search),
                        onPressed: _fetchDefinitions,
                      ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty)
                      ? 'Required'
                      : null,
            ),
            const SizedBox(height: 16),
            ..._defCtrls.asMap().entries.map((entry) {
              final i = entry.key;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: entry.value,
                        decoration: InputDecoration(
                          labelText: _defCtrls.length > 1
                              ? 'Definition ${i + 1}'
                              : 'Definition',
                        ),
                      ),
                    ),
                    if (_defCtrls.length > 1)
                      IconButton(
                        icon: const Icon(
                            Icons.remove_circle_outline),
                        onPressed: () => setState(
                            () => _defCtrls.removeAt(i)),
                      ),
                  ],
                ),
              );
            }),

            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => setState(
                () => _defCtrls.add(TextEditingController()),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Text(
                      'Add another definition',
                      style: TextStyle(
                        color: Theme.of(context)
                            .colorScheme
                            .primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.add_circle_outline,
                      color: Theme.of(context)
                          .colorScheme
                          .primary,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _hintCtrl,
              decoration: const InputDecoration(
                  labelText: 'Hint (optional)'),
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