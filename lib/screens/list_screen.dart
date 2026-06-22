import 'package:flutter/material.dart';
import 'package:tp06_dap_szwarcer_5lc/main.dart';
import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_info_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {

  final List<Jugador> jugadores = [

    Jugador(
      nombre: "Messi",
      nombreCompleto: "Lionel Andrés Messi",
      dorsal: 10,
      posicion: "Delantero",
      edad: 39,
      club: "Inter Miami",
      imagen: "assets/messi.jpg",
    ),

    Jugador(
      nombre: "Dibu Martínez",
      nombreCompleto: "Emiliano Martínez",
      dorsal: 23,
      posicion: "Arquero",
      edad: 33,
      club: "Aston Villa",
      imagen: "assets/dibu.jpg",
    ),

    Jugador(
      nombre: "Julián Álvarez",
      nombreCompleto: "Julián Álvarez",
      dorsal: 9,
      posicion: "Delantero",
      edad: 26,
      club: "Atlético Madrid",
      imagen: "assets/julian.jpg",
    ),

    Jugador(
      nombre: "Enzo Fernández",
      nombreCompleto: "Enzo Fernández",
      dorsal: 8,
      posicion: "Mediocampista",
      edad: 25,
      club: "Chelsea",
      imagen: "assets/enzo.jpg",
    ),

    Jugador(
      nombre: "Rodrigo De Paul",
      nombreCompleto: "Rodrigo De Paul",
      dorsal: 7,
      posicion: "Mediocampista",
      edad: 32,
      club: "Atlético Madrid",
      imagen: "assets/depaul.jpg",
    ),

    Jugador(
      nombre: "Cristian Romero",
      nombreCompleto: "Cristian Romero",
      dorsal: 13,
      posicion: "Defensor",
      edad: 28,
      club: "Tottenham",
      imagen: "assets/romero.jpg",
    ),

    Jugador(
      nombre: "Nicolás Otamendi",
      nombreCompleto: "Nicolás Otamendi",
      dorsal: 19,
      posicion: "Defensor",
      edad: 38,
      club: "Benfica",
      imagen: "assets/otamendi.jpg",
    ),

    Jugador(
      nombre: "Nicolás Tagliafico",
      nombreCompleto: "Nicolás Tagliafico",
      dorsal: 3,
      posicion: "Defensor",
      edad: 34,
      club: "Lyon",
      imagen: "assets/tagliafico.jpg",
    ),

    Jugador(
      nombre: "Nahuel Molina",
      nombreCompleto: "Nahuel Molina",
      dorsal: 16,
      posicion: "Defensor",
      edad: 28,
      club: "Atlético Madrid",
      imagen: "assets/molina.jpg",
    ),

    Jugador(
      nombre: "Alexis Mac Allister",
      nombreCompleto: "Alexis Mac Allister",
      dorsal: 20,
      posicion: "Mediocampista",
      edad: 27,
      club: "Liverpool",
      imagen: "assets/macallister.jpg",
    ),

    Jugador(
      nombre: "Nicolás González",
      nombreCompleto: "Nicolás González",
      dorsal: 15,
      posicion: "Delantero",
      edad: 28,
      club: "Juventus",
      imagen: "assets/gonzalez.jpg",
    ),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Selección Argentina"),
      ),

      body: Column(

        children: [

          const SizedBox(height: 20),

          Text(
            "Bienvenido $currentUserName",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: jugadores.length,

              itemBuilder: (context, index) {

                final jugador = jugadores[index];

                return Card(
                  margin: const EdgeInsets.all(8),

                  child: ListTile(

                    leading: CircleAvatar(
                      backgroundImage: AssetImage(
                        jugador.imagen,
                      ),
                    ),

                    title: Text(jugador.nombre),

                    subtitle: Text(
                      "Dorsal: ${jugador.dorsal}",
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PlayerInfoScreen(
                            jugador: jugador,
                          ),
                        ),
                      );
                    },

                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}