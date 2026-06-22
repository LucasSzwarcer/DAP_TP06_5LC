import 'package:flutter/material.dart';
import 'package:tp06_dap_szwarcer_5lc/core/router/app_router.dart';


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

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp.router(
      routerConfig: appRouter,
    );

  }

}