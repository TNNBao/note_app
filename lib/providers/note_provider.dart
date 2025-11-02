import 'package:flutter/material.dart';
import '../models/note_model.dart';

class NoteProvider with ChangeNotifier {
  final List<NoteModel> _notes = [];

  List<NoteModel> get notes => List.unmodifiable(_notes);

  void addNote(String title, String content) {
    final newNote = NoteModel(
      id: DateTime.now().toString(),
      title: title,
      content: content,
    );
    _notes.add(newNote);
    notifyListeners();
  }

  void updateNote(String id, String title, String content) {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index] = NoteModel(id: id, title: title, content: content);
      notifyListeners();
    }
  }

  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
  }

  NoteModel? findById(String id) {
    return _notes.firstWhere(
      (note) => note.id == id,
      orElse: () => NoteModel(id: '', title: '', content: ''),
    );
  }
}
