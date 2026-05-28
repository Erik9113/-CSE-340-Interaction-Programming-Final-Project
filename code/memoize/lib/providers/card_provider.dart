import 'package:flutter/foundation.dart';
import 'package:drift/drift.dart' show Value;
import '../database/database.dart';
import '../providers/undo_redo_provider.dart';
import '../providers/app_models.dart';




class CardProvider extends ChangeNotifier {
 
  final AppDatabase db;
 
  final UndoProvider undoProvider;

  CardProvider({
    required this.db,
    required this.undoProvider,
  });
  Stream<List<Card>> watchCardsForDeck(int deckId) =>
      db.watchCardsForDeck(deckId);

 
  Future<List<CardWithDefinitions>> getCardsWithDefinitions(
      int deckId) async {
    final cards = await db.getCardsForDeck(deckId);
    final result = <CardWithDefinitions>[];

    for (final card in cards) {
      final defs = await db.getDefinitionsForCard(card.id);
      result.add(CardWithDefinitions(card: card, definitions: defs));
    }

    return result;
  }


  Future<int> createCard({
    required int deckId,
    required String term,
    String? hint,
    required List<String> definitions,
  }) async {
    final cardId = await db.insertCard(CardsCompanion.insert(
      deckId: deckId,
      term: term,
      hint: Value(hint),
    ));
    await db.replaceDefinitionsForCard(cardId, definitions);
    return cardId;
  }

  Future<void> saveCard(
    Card card, {
    required String term,
    String? hint,
    required List<String> definitions,
  }) async {
    await db.updateCard(
      card.toCompanion(true).copyWith(
            term: Value(term),
            hint: Value(hint),
          ),
    );
    await db.replaceDefinitionsForCard(card.id, definitions);
  }
 
  Future<void> deleteCard(CardWithDefinitions cwd) async {
    await db.deleteCard(cwd.card.id);

    int? restoredId;

    undoProvider.addUndoAction(
      label: 'deleteCard',
      undo: () async {
        if (restoredId != null) return;
        restoredId = await db.insertCard(CardsCompanion.insert(
          deckId: cwd.card.deckId,
          term: cwd.card.term,
          hint: Value(cwd.card.hint),
        ));
        await db.replaceDefinitionsForCard(
          restoredId!,
          cwd.definitions.map((d) => d.content).toList(),
        );
        notifyListeners();
      },
      redo: () async {
        if (restoredId == null) return;
        await db.deleteCard(restoredId!);
        restoredId = null;
        notifyListeners();
      },
    );
  }
}