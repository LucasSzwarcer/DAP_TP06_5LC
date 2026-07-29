import 'package:flutter/material.dart';
import 'package:tp06_dap_szwarcer_5lc/main.dart';
import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';


class PlayerFormScreen extends StatefulWidget {

  final Jugador? jugador;

  const PlayerFormScreen({
    super.key,
    this.jugador,
  });


  @override
  State<PlayerFormScreen> createState() => _PlayerFormScreenState();
}


class _PlayerFormScreenState extends State<PlayerFormScreen> {


  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController nombreCompletoController =
      TextEditingController();

  final TextEditingController dorsalController =
      TextEditingController();

  final TextEditingController posicionController =
      TextEditingController();

  final TextEditingController edadController =
      TextEditingController();

  final TextEditingController clubController =
      TextEditingController();

  final TextEditingController imagenController =
      TextEditingController();



  @override
  void initState() {

    super.initState();


    // Si recibe un jugador, estamos editando
    if (widget.jugador != null) {

      nombreController.text =
          widget.jugador!.nombre;

      nombreCompletoController.text =
          widget.jugador!.nombreCompleto;

      dorsalController.text =
          widget.jugador!.dorsal.toString();

      posicionController.text =
          widget.jugador!.posicion;

      edadController.text =
          widget.jugador!.edad.toString();

      clubController.text =
          widget.jugador!.club;

      imagenController.text =
          widget.jugador!.imagen;

    }

  }



  void guardarJugador() {


    if (widget.jugador == null) {


      // CREAR jugador nuevo

      jugadores.add(

        Jugador(

          nombre: nombreController.text,

          nombreCompleto:
              nombreCompletoController.text,

          dorsal:
              int.parse(dorsalController.text),

          posicion:
              posicionController.text,

          edad:
              int.parse(edadController.text),

          club:
              clubController.text,

          imagen:
              imagenController.text,

        ),

      );


    } else {


      // MODIFICAR jugador existente

      widget.jugador!.nombre =
          nombreController.text;

      widget.jugador!.nombreCompleto =
          nombreCompletoController.text;

      widget.jugador!.dorsal =
          int.parse(dorsalController.text);

      widget.jugador!.posicion =
          posicionController.text;

      widget.jugador!.edad =
          int.parse(edadController.text);

      widget.jugador!.club =
          clubController.text;

      widget.jugador!.imagen =
          imagenController.text;


    }


    Navigator.pop(context);

  }



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(

        title: Text(
          widget.jugador == null
              ? "Agregar jugador"
              : "Editar jugador",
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


                onPressed: guardarJugador,


                child: const Text(
                  "Guardar",
                ),


              ),


            ],

          ),

        ),

      ),

    );

  }

}