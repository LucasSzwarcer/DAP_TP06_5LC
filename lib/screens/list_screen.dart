import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp06_dap_szwarcer_5lc/main.dart';
import 'package:tp06_dap_szwarcer_5lc/providers/auth_provider.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_form_screen.dart';
import 'package:tp06_dap_szwarcer_5lc/screens/player_info_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text(
              "Selección Argentina",
            ),

            const SizedBox(width: 10),

            IconButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlayerFormScreen(),
                  ),
                );

                setState(() {});
              },

              icon: const Icon(
                Icons.add,
                color: Colors.black,
                size: 30,
              ),
            ),
          ],
        ),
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

          Expanded(
            child: ListView.builder(
              itemCount: jugadores.length,

              itemBuilder: (context, index) {
                final jugador = jugadores[index];

                return Card(
                  margin: const EdgeInsets.all(8),

                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: jugador.imagen.startsWith("http")
                          ? NetworkImage(jugador.imagen)
                          : AssetImage(jugador.imagen)
                              as ImageProvider,
                    ),

                    title: Text(jugador.nombre),

                    subtitle: Text(
                      "Dorsal: ${jugador.dorsal}",
                    ),

                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlayerInfoScreen(
                            jugador: jugador,
                          ),
                        ),
                      );

                      setState(() {});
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