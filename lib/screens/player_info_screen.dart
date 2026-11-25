import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';
import 'package:tp06_dap_szwarcer_5lc/providers/player_provider.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_form_screen.dart';

class PlayerInfoScreen extends ConsumerWidget {
  final Jugador jugador;

  const PlayerInfoScreen({
    super.key,
    required this.jugador,
  });

  Future<void> eliminarJugador(BuildContext context, WidgetRef ref) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Eliminar jugador"),
          content: Text("¿Querés eliminar a ${jugador.nombre}?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Eliminar"),
            ),
          ],
        );
      },
    );

    if (confirmar != true) return;

    try {
      if (jugador.id == null) {
        throw Exception("El jugador no tiene un ID válido");
      }

      await ref.read(playerServiceProvider).eliminarJugador(jugador.id!);

      if (!context.mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error al eliminar el jugador: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(jugador.nombre),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                jugador.imagen.startsWith("http")
                    ? Image.network(
                        jugador.imagen,
                        height: 250,
                      )
                    : Image.asset(
                        jugador.imagen,
                        height: 250,
                      ),
                const SizedBox(height: 20),
                Text(
                  jugador.nombreCompleto,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  jugador.descripcion.isEmpty
                      ? "Sin descripción"
                      : jugador.descripcion,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                Text("Posición: ${jugador.posicion}"),
                Text("Dorsal: ${jugador.dorsal}"),
                Text("Edad: ${jugador.edad}"),
                Text("Club: ${jugador.club}"),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PlayerFormScreen(
                          jugador: jugador,
                        ),
                      ),
                    );

                    if (!context.mounted) return;

                    Navigator.pop(context);
                  },
                  child: const Text("Editar"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => eliminarJugador(context, ref),
                  child: const Text("Eliminar"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}