import 'package:flutter/material.dart';
import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';

class PlayerInfoScreen extends StatelessWidget {

  final Jugador jugador;

  const PlayerInfoScreen({
    super.key,
    required this.jugador,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(jugador.nombre),
      ),

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Image.asset( 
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
              ),

              const SizedBox(height: 20),

              Text('Posición: ${jugador.posicion}'),
              Text('Dorsal: ${jugador.dorsal}'),
              Text('Edad: ${jugador.edad}'),
              Text('Club: ${jugador.club}'),

            ],
          ),
        ),
      ),
    );
  }
}