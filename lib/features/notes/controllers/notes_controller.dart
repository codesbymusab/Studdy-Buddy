import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/features/notes/models/note_model.dart';

class NotesController extends ChangeNotifier {
  List<Note>? _notes;

  List<Note> get notes => List.unmodifiable(_notes?.toList() ?? []);
  Future<bool> initializeNotes(BuildContext context, String topicId) async {
    _notes = await context.read<StudyBuddyServices>().fetchNotes(topicId);
    return true;
  }

  Future<void> addNote(BuildContext context, Note newNote) async {
    await context.read<StudyBuddyServices>().addNote(newNote);
    _notes!.add(newNote);
    notifyListeners();
  }

  Future<void> deleteNote(BuildContext context, String id) async {
    await context.read<StudyBuddyServices>().removeNote(id);
    _notes!.removeWhere((note) => note.id == id);
    notifyListeners();
  }

  Future<void> updateNote(BuildContext context, Note note) async {
    await context.read<StudyBuddyServices>().updateNote(note);
    int index = _notes!.indexWhere((n) => n.id == note.id);
    _notes![index] = note;
    notifyListeners();
  }
}
