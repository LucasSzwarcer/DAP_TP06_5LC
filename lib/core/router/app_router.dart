import 'package:go_router/go_router.dart';

import 'package:tp06_dap_szwarcer_5lc/screens/login_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/list_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_form_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/register_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',

  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) {
        return const LoginScreen();
      },
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) {
        return const RegisterScreen();
      },
    ),

    GoRoute(
      path: '/list',
      builder: (context, state) {
        return const ListScreen();
      },
    ),

    GoRoute(
      path: '/form',
      builder: (context, state) {
        return const PlayerFormScreen();
      },
    ),
  ],
);