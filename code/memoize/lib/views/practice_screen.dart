import 'dart:math';
import 'package:flutter/material.dart';
import '../database/database.dart';
import '../providers/app_models.dart';

class PracticeScreen extends StatefulWidget {
  final List<CardWithDefinitions> cards;

  final Deck deck;

  const PracticeScreen({
    super.key,
    required this.cards,
    required this.deck,
  });

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen>
    with SingleTickerProviderStateMixin {
  late List<CardWithDefinitions> _shuffled;

  int _index = 0;
  int _defIndex = 0;

  bool _showingTerm = true;

  bool _done = false;

  int _studied = 0;

  late AnimationController _flipCtrl; 
  late Animation<double> _flipAnim;

  @override
  void initState() {
    super.initState();
    _shuffled = List.from(widget.cards)..shuffle(Random());

    _flipCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _flipAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    super.dispose();
  }
  CardWithDefinitions get _current => _shuffled[_index];

  void _onTap() {
    if (_done) return;
    setState(() {
      if (_showingTerm) {
        _showingTerm = false;
        _flipCtrl.forward(from: 0);
      } else {
        final defs = _current.definitions;
        if (defs.length > 1 && _defIndex < defs.length - 1) {
          _defIndex++;
        } else {
          _showingTerm = true;
          _defIndex = 0;
          _flipCtrl.reverse(from: 1);
        }
      }
    });
  }
 
  void _nextCard() {
    setState(() {
      _studied++;
      if (_index >= _shuffled.length - 1) {
        _done = true;
      } else {
        _index++;
        _defIndex = 0;
        _showingTerm = true;
        _flipCtrl.value = 0;
      }
    });
  }

 
  String get _cardText {
    if (_showingTerm) return _current.card.term;
    final defs = _current.definitions;
    return defs.isEmpty ? '(no definition)' : defs[_defIndex].content;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

   
    if (_done) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.deck.title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 80,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 24),
                Text(
                  'Session Complete!',
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                Text(
                  'Cards studied: $_studied',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () => setState(() {
                    _shuffled.shuffle(Random());
                    _index = 0;
                    _defIndex = 0;
                    _showingTerm = true;
                    _done = false;
                    _studied = 0;
                    _flipCtrl.value = 0;
                  }),
                  child: const Text('Restart'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to Deck'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.deck.title)),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${_index + 1} / ${_shuffled.length}',
                style: theme.textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: GestureDetector(
                onTap: _onTap,
                child: AnimatedBuilder(
                  animation: _flipAnim,
                  builder: (context, _) {
                    final angle = _flipAnim.value * pi; 
                    final isFront = angle <= pi / 2;

                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(
                            isFront ? angle : angle - pi),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: isFront
                              ? theme.colorScheme
                                  .surfaceContainerHighest
                              : theme.colorScheme
                                  .primaryContainer,
                          borderRadius:
                              BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(20),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(28),
                            child: Text(
                              _cardText,
                              textAlign: TextAlign.center,
                              style: theme.textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isFront
                                    ? theme.colorScheme.onSurface
                                    : theme.colorScheme
                                        .onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),
            Text(
              'Tap to flip',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withAlpha(120),
              ),
            ),

            const SizedBox(height: 12),
            if (!_showingTerm &&
                _current.definitions.length > 1)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _current.definitions.length,
                    (i) => Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 3),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == _defIndex
                            ? theme.colorScheme.primary
                            : theme.colorScheme.primary
                                .withAlpha(60),
                      ),
                    ),
                  ),
                ),
              ),
            OutlinedButton.icon(
              icon: const Icon(Icons.skip_next),
              label: const Text('Skip'),
              onPressed: _nextCard,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}