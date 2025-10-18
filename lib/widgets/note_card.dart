import 'package:flutter/material.dart';
import 'package:notely/models/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ListTile(
        title: Text(note.title),
        subtitle: Text(note.content),
        onTap: onTap,
      ),
    );
  }
}