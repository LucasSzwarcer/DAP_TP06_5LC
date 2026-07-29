import 'package:flutter/material.dart';
import 'package:tp06_dap_szwarcer_5lc/core/router/app_router.dart';
import 'package:tp06_dap_szwarcer_5lc/entites/player.dart';

void main() {
  runApp(const MyApp());
}

class User {
  final String name;
  final String email;
  final String password;

  User({
    required this.name,
    required this.email,
    required this.password,
  });
}

final List<User> users = [
  User(
    name: 'Amelia Pope',
    email: 'ameliapope@yahoo.com',
    password: 'popenew1029',
  ),
  User(
    name: 'Andy Yoder',
    email: 'andyyoder@gmail.com',
    password: 'YoderA567',
  ),
  User(
    name: 'Messi',
    email: 'messi@hotmail.com',
    password: 'MessiGoat01',
  ),
  User(
    name: 'Ferran Torres',
    email: 'ferran@gmail.com',
    password: 'GOOOOL',
  ),
];

String currentUserName = '';

final List<Jugador> jugadores = [
  Jugador(
    nombre: "Messi",
    nombreCompleto: "Lionel Andrés Messi",
    dorsal: 10,
    posicion: "Extremo Derecho",
    edad: 39,
    club: "Inter Miami",
    imagen: "assets/messi.webp",
  ),
  Jugador(
    nombre: "Dibu Martínez",
    nombreCompleto: "Emiliano Martínez",
    dorsal: 23,
    posicion: "Arquero",
    edad: 33,
    club: "Aston Villa",
    imagen: "assets/dibu.webp",
  ),
  Jugador(
    nombre: "Julián Álvarez",
    nombreCompleto: "Julián Álvarez",
    dorsal: 9,
    posicion: "Delantero",
    edad: 26,
    club: "Atlético Madrid",
    imagen: "assets/julian.webp",
  ),
  Jugador(
    nombre: "Enzo Fernández",
    nombreCompleto: "Enzo Fernández",
    dorsal: 8,
    posicion: "Mediocampista",
    edad: 25,
    club: "Chelsea",
    imagen: "assets/enzo.webp",
  ),
  Jugador(
    nombre: "Rodrigo De Paul",
    nombreCompleto: "Rodrigo De Paul",
    dorsal: 7,
    posicion: "Mediocampista",
    edad: 32,
    club: "Inter Miami",
    imagen: "assets/depaul.webp",
  ),
  Jugador(
    nombre: "Cristian Romero",
    nombreCompleto: "Cristian Romero",
    dorsal: 13,
    posicion: "Defensa Central",
    edad: 28,
    club: "Tottenham",
    imagen: "assets/romero.webp",
  ),
  Jugador(
    nombre: "Nicolás Otamendi",
    nombreCompleto: "Nicolás Otamendi",
    dorsal: 19,
    posicion: "Defensa Central",
    edad: 38,
    club: "River Plate",
    imagen: "assets/otamendi.webp",
  ),
  Jugador(
    nombre: "Nicolás Tagliafico",
    nombreCompleto: "Nicolás Tagliafico",
    dorsal: 3,
    posicion: "Lateral Izquierdo",
    edad: 34,
    club: "Lyon",
    imagen: "assets/tagliafico.webp",
  ),
  Jugador(
    nombre: "Nahuel Molina",
    nombreCompleto: "Nahuel Molina",
    dorsal: 16,
    posicion: "Lateral Derecho",
    edad: 28,
    club: "Atlético Madrid",
    imagen: "assets/molina.webp",
  ),
  Jugador(
    nombre: "Alexis Mac Allister",
    nombreCompleto: "Alexis Mac Allister",
    dorsal: 20,
    posicion: "Mediocampista",
    edad: 27,
    club: "Liverpool",
    imagen: "assets/macallister.webp",
  ),
  Jugador(
    nombre: "Nicolás González",
    nombreCompleto: "Nicolás González",
    dorsal: 15,
    posicion: "Extremo izquierdo",
    edad: 28,
    club: "Atlético de Madrid",
    imagen: "assets/gonzalez.webp",
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
    );
  }
}