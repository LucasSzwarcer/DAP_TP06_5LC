
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';
import 'package:tp06_dap_szwarcer_5lc/providers/auth_provider.dart';

final jugadoresProvider = StreamProvider<List<Jugador>>((ref) {
  final user = ref.watch(
    authProvider.select((state) => state.user),
  );

  if (user == null) {
    return Stream.value([]);
  }

  return FirebaseFirestore.instance
      .collection('jugadores')
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) {
      return Jugador.fromMap(doc.id, doc.data());
    }).toList();
  });
});

final playerServiceProvider = Provider<PlayerService>((ref) {
  return PlayerService();
});

class PlayerService {
  final CollectionReference<Map<String, dynamic>> _jugadores =
      FirebaseFirestore.instance.collection('jugadores');

  Future<void> agregarJugador(Jugador jugador) async {
    await _jugadores.add(jugador.toMap());
  }

  Future<void> modificarJugador(Jugador jugador) async {
    if (jugador.id == null) {
      throw Exception('El jugador no tiene un ID válido');
    }

    await _jugadores.doc(jugador.id).update(jugador.toMap());
  }

  Future<void> eliminarJugador(String id) async {
    await _jugadores.doc(id).delete();
  }
}