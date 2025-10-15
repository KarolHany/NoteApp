import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:noteapp/feature/data/models/note_model.dart';

class NoteProvider extends ChangeNotifier {
  late Box<NoteModel> _noteBox;
  List<NoteModel> _notes = [];

  List<NoteModel> get notes => _notes;

  Future<void> initializeHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(NoteModelAdapter());
    _noteBox = await Hive.openBox<NoteModel>('notes');
    loadNotes();
  }

  void loadNotes() {
    _notes = _noteBox.values.toList();
    sortNotesByDate();
    notifyListeners();
  }

  Future<void> addNote({required String title, required String content}) async {
    final newNote = NoteModel(
      title: title,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await _noteBox.add(newNote);
    loadNotes(); // This should trigger notifyListeners()
  }

  Future<void> updateNote({
    required String title,
    required String content,
    required NoteModel note,
  }) async {
    note.title = title;
    note.content = content;
    note.updatedAt = DateTime.now();
    await note.save();
    loadNotes(); // This should trigger notifyListeners()
  }

  Future<void> deleteNote({required NoteModel note}) async {
    await note.delete();
    loadNotes(); // This should trigger notifyListeners()
  }

  void sortNotesByDate() {
    _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  List<NoteModel> searchNotes(String query) {
    if (query.isEmpty) return _notes;
    return _notes.where((note) =>
      note.title.toLowerCase().contains(query.toLowerCase()) ||
      note.content.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}