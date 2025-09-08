import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note_model.dart';

class NoteService {
  static const String notesKey = 'notes_list';

  Future<List<Note>> getNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? notesString = prefs.getString(notesKey);

    if (notesString == null) return [];

    final List decoded = jsonDecode(notesString);
    return decoded.map((e) => Note.fromMap(e)).toList();
  }

  Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(notes.map((e) => e.toMap()).toList());
    await prefs.setString(notesKey, encoded);
  }

  Future<void> addNote(Note note) async {
    final notes = await getNotes();
    notes.add(note);
    await saveNotes(notes);
  }

  Future<void> updateNoteAt(int index, Note note) async {
    final notes = await getNotes();
    notes[index] = note;
    await saveNotes(notes);
  }

  Future<void> deleteNoteAt(int index) async {
    final notes = await getNotes();
    notes.removeAt(index);
    await saveNotes(notes);
  }
}
