import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:tp06_dap_szwarcer_5lc/providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController controller = TextEditingController();

  bool isEmailStep = true;
  bool isLoading = false;

  String message = 'Ingrese su mail';
  String? emailTemp;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> ingresar() async {
    if (isEmailStep) {
      final email = controller.text.trim();

      if (email.isEmpty || !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email)) {
        setState(() {
          message = 'Ingrese un mail válido';
        });
        return;
      }

      emailTemp = email;
      controller.clear();

      setState(() {
        isEmailStep = false;
        message = 'Ingrese contraseña';
      });
    } else {
      setState(() {
        isLoading = true;
      });

      final auth = ref.read(authProvider.notifier);

      final correcto = await auth.login(
        emailTemp!,
        controller.text,
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      if (correcto) {
        context.go('/list');
      } else {
        setState(() {
          message = ref.read(authProvider).errorMessage ?? 'Datos incorrectos';
          controller.clear();
        });
      }
    }
  }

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
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: controller,
                obscureText: !isEmailStep,
                keyboardType: isEmailStep
                    ? TextInputType.emailAddress
                    : TextInputType.visiblePassword,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) {
                  if (!isLoading) ingresar();
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isLoading ? null : ingresar,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Ingresar'),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  context.go('/register');
                },
                child: const Text('Registrarse'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}