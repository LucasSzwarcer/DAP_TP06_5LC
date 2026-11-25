import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final firebase.User? user;
  final String? errorMessage;

  AuthState({
    this.user,
    this.errorMessage,
  });

  String get currentUserName => user?.displayName ?? '';

  String get currentUserEmail => user?.email ?? '';

  AuthState copyWith({
    firebase.User? user,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      user: user ?? this.user,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final authProvider = StateNotifierProvider<AuthProvider, AuthState>((ref) {
  return AuthProvider();
});

class AuthProvider extends StateNotifier<AuthState> {
  final firebase.FirebaseAuth _auth = firebase.FirebaseAuth.instance;

  late final StreamSubscription<firebase.User?> _subscription;

  AuthProvider() : super(AuthState(user: firebase.FirebaseAuth.instance.currentUser)) {
    _subscription = _auth.authStateChanges().listen((user) {
      state = AuthState(user: user);
    });
  }

  Future<bool> login(String email, String password) async {
    try {
      state = state.copyWith(clearError: true);

      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return true;
    } on firebase.FirebaseAuthException catch (e) {
      state = AuthState(
        user: _auth.currentUser,
        errorMessage: e.message ?? 'Error al iniciar sesión',
      );
      return false;
    }
  }

  Future<bool> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      state = state.copyWith(clearError: true);

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(name);
      await _auth.currentUser?.reload();
      await _auth.signOut();

      return true;
    } on firebase.FirebaseAuthException catch (e) {
      state = AuthState(
        user: _auth.currentUser,
        errorMessage: e.message ?? 'Error al registrar usuario',
      );
      return false;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  Future<bool> changePassword(
    String actual,
    String nueva,
  ) async {
    try {
      state = state.copyWith(clearError: true);

      final user = _auth.currentUser;

      if (user == null || user.email == null) {
        state = AuthState(
          user: user,
          errorMessage: 'No hay ningún usuario conectado',
        );
        return false;
      }

      final credential = firebase.EmailAuthProvider.credential(
        email: user.email!,
        password: actual,
      );

      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(nueva);

      return true;
    } on firebase.FirebaseAuthException catch (e) {
      state = AuthState(
        user: _auth.currentUser,
        errorMessage: e.message ?? 'Error al cambiar la contraseña',
      );
      return false;
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}