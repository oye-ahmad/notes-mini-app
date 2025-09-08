import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note_model.dart';
import '../viewmodels/note_viewmodel.dart';

class AddEditNoteView extends StatefulWidget {
  final int? index;
  final Note? note;

  const AddEditNoteView({super.key, this.index, this.note});

  @override
  State<AddEditNoteView> createState() => _AddEditNoteViewState();
}

class _AddEditNoteViewState extends State<AddEditNoteView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.note?.title ?? "");
    _descCtrl = TextEditingController(text: widget.note?.description ?? "");
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<NoteViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Add Note" : "Edit Note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Title cannot be empty" : null,
              ),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final note = Note(
                      title: _titleCtrl.text,
                      description: _descCtrl.text,
                    );

                    if (widget.note == null) {
                      vm.addNote(note);
                    } else {
                      vm.updateNoteAt(widget.index!, note);
                    }

                    Navigator.pop(context);
                  }
                },
                child: const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
