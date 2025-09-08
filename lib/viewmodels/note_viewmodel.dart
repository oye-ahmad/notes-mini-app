import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/note_services.dart';

class NoteViewModel extends ChangeNotifier {
  final NoteService _service = NoteService();
  List<Note> notes = [];

  Future<void> loadNotes() async {
    notes = await _service.getNotes();
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _service.addNote(note);
    await loadNotes();
  }

  Future<void> updateNoteAt(int index, Note note) async {
    await _service.updateNoteAt(index, note);
    await loadNotes();
  }

  Future<void> deleteNoteAt(int index, BuildContext context) async {
    final deletedNote = notes[index];
    await _service.deleteNoteAt(index);
    await loadNotes();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Note deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => addNote(deletedNote),
        ),
      ),
    );
  }
}
