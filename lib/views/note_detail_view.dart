import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notely/blocs/notes/notes_bloc.dart';
import 'package.notely/blocs/notes/notes_event.dart';
import 'package:notely/models/note.dart';

class NoteDetailView extends StatefulWidget {
  final Note? note;

  const NoteDetailView({super.key, this.note});

  @override
  _NoteDetailViewState createState() => _NoteDetailViewState();
}

class _NoteDetailViewState extends State<NoteDetailView> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'New Note' : 'Edit Note'),
        actions: [
          if (widget.note != null)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<NotesBloc>().add(DeleteNote(widget.note!.id!));
                Navigator.of(context).pop();
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: 'Content',
                  border: OutlineInputBorder(),
                ),
                maxLines: null,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final title = _titleController.text;
          final content = _contentController.text;

          if (title.isNotEmpty && content.isNotEmpty) {
            if (widget.note == null) {
              context.read<NotesBloc>().add(AddNote(Note(
                    title: title,
                    content: content,
                    createdAt: Timestamp.now(),
                  )));
            } else {
              context.read<NotesBloc>().add(UpdateNote(Note(
                    id: widget.note!.id,
                    title: title,
                    content: content,
                    createdAt: widget.note!.createdAt,
                  )));
            }
            Navigator.of(context).pop();
          }
        },
        child: const Icon(Icons.save),
      ),
    );
  }
}