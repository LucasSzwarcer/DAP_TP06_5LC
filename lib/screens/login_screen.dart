import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tp06_dap_szwarcer_5lc/main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController controller =
      TextEditingController();

  bool isEmailStep = true;

  String message = 'Ingrese su mail';

  String? emailTemp;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(16),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Text(
                message,
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: controller,
                obscureText: !isEmailStep,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed: () {

                  if (isEmailStep) {

                    final exists = users.any(
                      (u) => u.email == controller.text,
                    );

                    if (exists) {

                      emailTemp = controller.text;

                      controller.clear();

                      setState(() {
                        isEmailStep = false;
                        message = 'Ingrese contraseña';
                      });

                    } else {

                      setState(() {
                        message = 'Mail incorrecto';
                      });

                    }

                  } else {

                    final valid = users.any(
                      (u) =>
                          u.email == emailTemp &&
                          u.password == controller.text,
                    );

                    if (valid) {

                      final user = users.firstWhere(
                        (u) =>
                            u.email == emailTemp &&
                            u.password == controller.text,
                      );

                      currentUserName = user.name;

                      context.go('/list');

                    } else {

                      setState(() {

                        message = 'Contraseña incorrecta';

                        isEmailStep = true;

                        controller.clear();

                      });

                    }

                  }

                },

                child: const Text('Ingresar'),

              ),

            ],

          ),

        ),

      ),

    );

  }
}