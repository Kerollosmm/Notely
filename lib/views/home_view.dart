import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:notely/blocs/notes/notes_bloc.dart';
import 'package:notely/blocs/notes/notes_state.dart';
import 'package:notely/models/note.dart';
import 'package:notely/views/note_detail_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  String _parsePlainText(String quillJson) {
    // This function safely parses Quill's JSON format into plain text.
    // It handles potential errors and provides a fallback for non-JSON content.
    try {
      final decoded = jsonDecode(quillJson);
      final doc = Document.fromJson(decoded);
      return doc.toPlainText().trim();
    } catch (e) {
      // Fallback for plain text notes or invalid JSON.
      return quillJson;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Dark theme background
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        title: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF202124),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white70),
                onPressed: () {
                  // TODO: Implement drawer or menu functionality.
                },
              ),
              const Expanded(
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search your notes',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.grid_view, color: Colors.white70),
                onPressed: () {
                  // TODO: Implement layout toggle functionality.
                },
              ),
              const CircleAvatar(
                // Replace with user's profile picture
                backgroundImage: NetworkImage('https://placekitten.com/100/100'),
                radius: 16,
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<NotesBloc, NotesState>(
        builder: (context, state) {
          if (state is NotesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NotesLoaded) {
            if (state.notes.isEmpty) {
              return const Center(
                child: Text(
                  'You have no notes yet.',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            // TODO: Implement logic to separate pinned from other notes.
            final pinnedNotes = state.notes;
            final otherNotes = state.notes;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PINNED',
                    style: TextStyle(
                      color: Colors.white54,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildNotesGrid(context, pinnedNotes),
                  const SizedBox(height: 24),
                  const Text(
                    'OTHERS',
                    style: TextStyle(
                      color: Colors.white54,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildNotesGrid(context, otherNotes),
                ],
              ),
            );
          } else if (state is NotesError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.white)));
          }
          return const Center(
              child: Text('Start taking notes!', style: TextStyle(color: Colors.white)));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const NoteDetailView(),
            ),
          );
        },
        backgroundColor: const Color(0xFF8AB4F8),
        child: const Icon(Icons.add, color: Color(0xFF202124)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  Widget _buildNotesGrid(BuildContext context, List<Note> notes) {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      itemCount: notes.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final note = notes[index];
        final plainTextContent = _parsePlainText(note.content);

        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => NoteDetailView(note: note),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: const Color(0xFF202124),
              border: Border.all(color: Colors.white30, width: 0.5),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (note.title.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(
                      note.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                if (plainTextContent.isNotEmpty)
                  Text(
                    plainTextContent,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}