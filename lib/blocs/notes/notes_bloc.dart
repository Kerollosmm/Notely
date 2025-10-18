import 'package:bloc/bloc.dart';
import 'package:notely/blocs/notes/notes_event.dart';
import 'package:notely/blocs/notes/notes_state.dart';
import 'package:notely/services/notes_service.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  final NotesService _notesService;

  NotesBloc(this._notesService) : super(NotesInitial()) {
    on<LoadNotes>((event, emit) async {
      emit(NotesLoading());
      try {
        final notes = await _notesService.getNotes();
        emit(NotesLoaded(notes));
      } catch (e) {
        emit(NotesError('Failed to load notes.'));
      }
    });

    on<AddNote>((event, emit) async {
      try {
        await _notesService.addNote(event.note);
        add(LoadNotes());
      } catch (e) {
        emit(NotesError('Failed to add note.'));
      }
    });

    on<UpdateNote>((event, emit) async {
      try {
        await _notesService.updateNote(event.note);
        add(LoadNotes());
      } catch (e) {
        emit(NotesError('Failed to update note.'));
      }
    });

    on<DeleteNote>((event, emit) async {
      try {
        await _notesService.deleteNote(event.noteId);
        add(LoadNotes());
      } catch (e) {
        emit(NotesError('Failed to delete note.'));
      }
    });
  }
}