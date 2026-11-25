
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:tp06_dap_szwarcer_5lc/screens/login_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/list_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_form_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/register_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/profile_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/resetpass_screen.dart';

class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier() {
    _subscription = FirebaseAuth.instance.authStateChanges().listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<User?> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final authRefreshNotifier = AuthRefreshNotifier();

final appRouter = GoRouter(
  initialLocation: '/login',
  refreshListenable: authRefreshNotifier,
  redirect: (context, state) {
    final usuario = FirebaseAuth.instance.currentUser;
    final estaAutenticado = usuario != null;
    final estaEnLogin = state.uri.path == '/login';
    final estaEnRegistro = state.uri.path == '/register';

    if (!estaAutenticado && !estaEnLogin && !estaEnRegistro) {
      return '/login';
    }

    if (estaAutenticado && (estaEnLogin || estaEnRegistro)) {
      return '/list';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/list',
      builder: (context, state) => const ListScreen(),
    ),
    GoRoute(
      path: '/form',
      builder: (context, state) => const PlayerFormScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/resetpass',
      builder: (context, state) => const ResetPassScreen(),
    ),
  ],
);