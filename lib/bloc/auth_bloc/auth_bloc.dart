import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AuthBloc() : super(AuthInitial()) {
    on<LoginEvent>(_login);
    on<RegisterEvent>(_register);
    on<LogoutEvent>(_logout);

    // Auto login if already authenticated
    if (_auth.currentUser != null) {
      emit(AuthAuthenticated());
    }
  }

  Future<void> _login(
      LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      emit(AuthAuthenticated());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? "Login failed"));
    } catch (e) {
      emit(AuthError("Something went wrong"));
    }
  }

  Future<void> _register(
      RegisterEvent event, Emitter<AuthState> emit) async {

    emit(AuthLoading());

    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      await _firestore
          .collection("employees")
          .doc(cred.user!.uid)
          .set({
        "name": event.name,
        "role": "Employee",
        "isCheckedIn": false,
        "createdAt": FieldValue.serverTimestamp(),
      });

      emit(AuthAuthenticated());

    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? "Registration failed"));
    } catch (e) {
      emit(AuthError("Something went wrong"));
    }
  }

  Future<void> _logout(
      LogoutEvent event, Emitter<AuthState> emit) async {
    await _auth.signOut();
    emit(AuthInitial());
  }
}