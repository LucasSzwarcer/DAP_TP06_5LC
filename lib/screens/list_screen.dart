import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:tp06_dap_szwarcer_5lc/providers/auth_provider.dart';
import 'package:tp06_dap_szwarcer_5lc/providers/player_provider.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_form_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_info_screen.dart';

class ListScreen extends ConsumerWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final jugadoresAsync = ref.watch(jugadoresProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Selección Argentina"),
        actions: [
          IconButton(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            onPressed: () {
              context.push('/profile');
            },
            icon: const Icon(Icons.person),
            tooltip: "Perfil",
          ),
          IconButton(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            onPressed: () {
              context.push('/resetpass');
            },
            icon: const Icon(Icons.lock_reset),
            tooltip: "Resetpass",
          ),
          IconButton(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            onPressed: () async {
              await ref.read(authProvider.notifier).logout();

              if (!context.mounted) return;

              context.go('/login');
            },
            icon: const Icon(Icons.logout),
            tooltip: "Cerrar sesión",
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "Bienvenido ${auth.currentUserName}",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlayerFormScreen(),
                  ),
                );
              },
              icon: const Icon(
                Icons.add,
                color: Colors.black,
                size: 30,
              ),
            ),
          ),
          Expanded(
            child: jugadoresAsync.when(
              data: (jugadores) {
                if (jugadores.isEmpty) {
                  return const Center(
                    child: Text("No hay jugadores registrados"),
                  );
                }

                return ListView.builder(
                  itemCount: jugadores.length,
                  itemBuilder: (context, index) {
                    final jugador = jugadores[index];

                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: jugador.imagen.startsWith("http")
                              ? NetworkImage(jugador.imagen)
                              : AssetImage(jugador.imagen) as ImageProvider,
                        ),
                        title: Text(jugador.nombre),
                        subtitle: Text(
                          "Dorsal: ${jugador.dorsal}",
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PlayerInfoScreen(
                                jugador: jugador,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
              loading: () {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
              error: (error, stackTrace) {
                return Center(
                  child: Text("Error al cargar jugadores: $error"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}