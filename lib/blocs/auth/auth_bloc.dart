import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notely/blocs/auth/auth_event.dart';
import 'package:notely/blocs/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthBloc() : super(AuthInitial()) {
    on<AuthLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.signInWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        emit(AuthAuthenticated(user: _auth.currentUser!));
      } on FirebaseAuthException catch (e) {
        emit(AuthError(message: e.message ?? 'An unknown error occurred.'));
      }
    });

    on<AuthRegisterRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.createUserWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        emit(AuthAuthenticated(user: _auth.currentUser!));
      } on FirebaseAuthException catch (e) {
        emit(AuthError(message: e.message ?? 'An unknown error occurred.'));
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.signOut();
        emit(AuthUnauthenticated());
      } catch (e) {
        emit(AuthError(message: 'Failed to sign out.'));
      }
    });
  }
}