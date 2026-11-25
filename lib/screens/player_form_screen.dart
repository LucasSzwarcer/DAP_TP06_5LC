import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';
import 'package:tp06_dap_szwarcer_5lc/providers/player_provider.dart';

class PlayerFormScreen extends ConsumerStatefulWidget {
  final Jugador? jugador;

  const PlayerFormScreen({
    super.key,
    this.jugador,
  });

  @override
  ConsumerState<PlayerFormScreen> createState() => _PlayerFormScreenState();
}

class _PlayerFormScreenState extends ConsumerState<PlayerFormScreen> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController nombreCompletoController =
      TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController dorsalController = TextEditingController();
  final TextEditingController posicionController = TextEditingController();
  final TextEditingController edadController = TextEditingController();
  final TextEditingController clubController = TextEditingController();
  final TextEditingController imagenController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    if (widget.jugador != null) {
      nombreController.text = widget.jugador!.nombre;
      nombreCompletoController.text = widget.jugador!.nombreCompleto;
      descripcionController.text = widget.jugador!.descripcion;
      dorsalController.text = widget.jugador!.dorsal.toString();
      posicionController.text = widget.jugador!.posicion;
      edadController.text = widget.jugador!.edad.toString();
      clubController.text = widget.jugador!.club;
      imagenController.text = widget.jugador!.imagen;
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    nombreCompletoController.dispose();
    descripcionController.dispose();
    dorsalController.dispose();
    posicionController.dispose();
    edadController.dispose();
    clubController.dispose();
    imagenController.dispose();
    super.dispose();
  }

  Future<void> guardarJugador() async {
    final nombre = nombreController.text.trim();
    final nombreCompleto = nombreCompletoController.text.trim();
    final descripcion = descripcionController.text.trim();
    final dorsal = int.tryParse(dorsalController.text.trim());
    final posicion = posicionController.text.trim();
    final edad = int.tryParse(edadController.text.trim());
    final club = clubController.text.trim();
    final imagen = imagenController.text.trim();

    if (nombre.isEmpty ||
        nombreCompleto.isEmpty ||
        descripcion.isEmpty ||
        dorsal == null ||
        posicion.isEmpty ||
        edad == null ||
        club.isEmpty ||
        imagen.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Completá todos los campos correctamente"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    final jugador = Jugador(
      id: widget.jugador?.id,
      nombre: nombre,
      nombreCompleto: nombreCompleto,
      descripcion: descripcion,
      dorsal: dorsal,
      posicion: posicion,
      edad: edad,
      club: club,
      imagen: imagen,
    );

    try {
      final servicio = ref.read(playerServiceProvider);

      if (widget.jugador == null) {
        await servicio.agregarJugador(jugador);
      } else {
        await servicio.modificarJugador(jugador);
      }

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error al guardar el jugador: $e"),
        ),
      );

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.jugador == null ? "Agregar jugador" : "Editar jugador",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: "Nombre",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nombreCompletoController,
                decoration: const InputDecoration(
                  labelText: "Nombre completo",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descripcionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Descripción",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: dorsalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Dorsal",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: posicionController,
                decoration: const InputDecoration(
                  labelText: "Posición",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: edadController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Edad",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: clubController,
                decoration: const InputDecoration(
                  labelText: "Club",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: imagenController,
                decoration: const InputDecoration(
                  labelText: "URL imagen",
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isLoading ? null : guardarJugador,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}