import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/note_viewmodel.dart';
import 'add_edit_note_view.dart';
import 'widgets/note_card.dart';

class NotesListView extends StatelessWidget {
  const NotesListView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NoteViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notes Mini App by Ahmad',
          style: TextStyle(
            color: Color.fromARGB(255, 187, 15, 255),
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: vm.notes.length,
        itemBuilder: (context, index) {
          return NoteCard(
            note: vm.notes[index],
            onDelete: () => vm.deleteNoteAt(index, context),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    AddEditNoteView(index: index, note: vm.notes[index]),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditNoteView()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
