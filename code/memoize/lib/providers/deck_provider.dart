import 'package:flutter/foundation.dart';
import 'package:drift/drift.dart' show Value;
import '../database/database.dart';
import 'undo_redo_provider.dart';

class DeckProvider extends ChangeNotifier {
  final AppDatabase db;

  final UndoProvider undoProvider;

  DeckProvider({
    required this.db,
    required this.undoProvider,
  });

  Stream<List<Deck>> watchAllDecks() => db.watchAllDecks();

  Future<Deck> getDeckById(int id) => db.getDeckById(id);

  Future<int> createDeck({
    required String title,
    String? description,
  }) =>
      db.insertDeck(DecksCompanion.insert(
        title: title,
        description: Value(description),
      ));

  Future<void> saveDeck(
    Deck deck, {
    required String title,
    String? description,
  }) async {
    await db.updateDeck(
      deck.toCompanion(true).copyWith(
            title: Value(title),
            description: Value(description),
          ),
    );
  }

 
  Future<void> deleteDeck(Deck deck) async {
    await db.deleteDeck(deck.id);

    int? restoredId;

    undoProvider.addUndoAction(
      label: 'deleteDeck',
      undo: () async {
        if (restoredId != null) return;
        restoredId = await db.insertDeck(DecksCompanion.insert(
          title: deck.title,
          description: Value(deck.description),
        ));
        notifyListeners();
      },
      redo: () async {
        if (restoredId == null) return;
        await db.deleteDeck(restoredId!);
        restoredId = null;
        notifyListeners();
      },
    );
  }
}