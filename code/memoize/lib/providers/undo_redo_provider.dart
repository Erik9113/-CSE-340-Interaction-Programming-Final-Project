import 'package:flutter/material.dart';

// This class contains the undo and redo feature.
class _UndoRedoEntry {
  // Stores a label for debugging
  final String label;
  // Undo or basically restores to a previous state.
  final Future<void> Function() undo;
  // Redo the action we just undone.
  final Future<void> Function() redo;

  const _UndoRedoEntry({
    required this.label,
    required this.undo,
    required this.redo,
  })

  // Implement undo and redo functionality.
}