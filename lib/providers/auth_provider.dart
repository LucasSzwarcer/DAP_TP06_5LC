import 'package:flutter/material.dart';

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

class AuthProvider extends ChangeNotifier {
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

  void register(String name, String email, String password) {
    users.add(
      User(
        name: name,
        email: email,
        password: password,
      ),
    );

    notifyListeners();
  }
}