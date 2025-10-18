import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:notely/models/note.dart';

class NotesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Note>> getNotes() async {
    try {
      final snapshot = await _firestore.collection('notes').get();
      return snapshot.docs.map((doc) => Note.fromFirestore(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addNote(Note note) async {
    try {
      await _firestore.collection('notes').add(note.toFirestore());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateNote(Note note) async {
    try {
      await _firestore.collection('notes').doc(note.id).update(note.toFirestore());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteNote(String noteId) async {
    try {
      await _firestore.collection('notes').doc(noteId).delete();
    } catch (e) {
      rethrow;
    }
  }
}