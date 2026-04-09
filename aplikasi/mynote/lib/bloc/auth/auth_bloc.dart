import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthBloc() : super(const AuthInitial()) {
    on<AuthSignInEvent>(_onSignIn);
    on<AuthSignUpEvent>(_onSignUp);
    on<AuthSignOutEvent>(_onSignOut);
    on<AuthCheckStatusEvent>(_onCheckStatus);
  }

  Future<void> _onSignIn(AuthSignInEvent event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthLoading());

      await _auth.signInWithEmailAndPassword(
        email: event.email.trim(),
        password: event.password.trim(),
      );

      final user = _auth.currentUser;
      if (user != null) {
        emit(AuthAuthenticated(user: user));
      } else {
        emit(const AuthError(message: "Gagal mendapatkan data pengguna"));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: e.message ?? "Login gagal"));
    } catch (e) {
      emit(AuthError(message: "Error: $e"));
    }
  }

  Future<void> _onSignUp(AuthSignUpEvent event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthLoading());

      if (event.password != event.confirmPassword) {
        emit(const AuthError(message: "Password tidak cocok"));
        return;
      }

      if (event.password.length < 6) {
        emit(const AuthError(message: "Password minimal 6 karakter"));
        return;
      }

      await _auth.createUserWithEmailAndPassword(
        email: event.email.trim(),
        password: event.password.trim(),
      );

      emit(const AuthSignedUp(message: "Akun berhasil dibuat, silakan login"));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: e.message ?? "Registrasi gagal"));
    } catch (e) {
      emit(AuthError(message: "Error: $e"));
    }
  }

  Future<void> _onSignOut(
    AuthSignOutEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthLoading());
      await _auth.signOut();
      emit(const AuthSignedOut());
    } catch (e) {
      emit(AuthError(message: "Logout gagal: $e"));
    }
  }

  Future<void> _onCheckStatus(
    AuthCheckStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        emit(AuthAuthenticated(user: user));
      } else {
        emit(const AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthError(message: "Error checking auth status: $e"));
    }
  }
}
