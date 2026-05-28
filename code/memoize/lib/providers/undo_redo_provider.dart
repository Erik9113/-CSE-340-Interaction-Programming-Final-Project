import 'package:flutter/foundation.dart';
class _UndoEntry {
 
  final String label;
 
  final Future<void> Function() undo;
 
  final Future<void> Function() redo;

  const _UndoEntry({
    required this.label,
    required this.undo,
    required this.redo,
  });
}
class UndoProvider extends ChangeNotifier {
 
  final List<_UndoEntry> _undoStack = [];
 
  final List<_UndoEntry> _redoStack = [];
 
  bool _isBusy = false;
 
  bool get canUndo => _undoStack.isNotEmpty;
 
  bool get canRedo => _redoStack.isNotEmpty;


  void addUndoAction({
    required String label,
    required Future<void> Function() undo,
    required Future<void> Function() redo,
  }) {
    _undoStack.add(
      _UndoEntry(label: label, undo: undo, redo: redo),
    );
    _redoStack.clear();
    notifyListeners();
  }

  Future<void> undo() async {
    if (_undoStack.isEmpty || _isBusy) return;
    _isBusy = true;

    try {
      final entry = _undoStack.removeLast();
      await entry.undo();
      _redoStack.add(entry);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> redo() async {
    if (_redoStack.isEmpty || _isBusy) return;
    _isBusy = true;

    try {
      final entry = _redoStack.removeLast();
      await entry.redo();
      _undoStack.add(entry);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }
}