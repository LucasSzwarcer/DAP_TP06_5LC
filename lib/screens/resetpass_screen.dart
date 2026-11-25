import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tp06_dap_szwarcer_5lc/providers/auth_provider.dart';

class ResetPassScreen extends ConsumerStatefulWidget {
  const ResetPassScreen({super.key});

  @override
  ConsumerState<ResetPassScreen> createState() => _ResetPassScreenState();
}

class _ResetPassScreenState extends ConsumerState<ResetPassScreen> {
  final TextEditingController actualController = TextEditingController();
  final TextEditingController nuevaController = TextEditingController();
  final TextEditingController confirmarController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    actualController.dispose();
    nuevaController.dispose();
    confirmarController.dispose();
    super.dispose();
  }

  Future<void> cambiarPassword() async {
    final actual = actualController.text;
    final nueva = nuevaController.text;
    final confirmar = confirmarController.text;

    if (actual.isEmpty || nueva.isEmpty || confirmar.isEmpty) {
      mostrarMensaje('Completá todos los campos');
      return;
    }

    if (nueva.length < 6) {
      mostrarMensaje('La nueva contraseña debe tener al menos 6 caracteres');
      return;
    }

    if (nueva != confirmar) {
      mostrarMensaje('Las nuevas contraseñas no coinciden');
      return;
    }

    if (nueva == actual) {
      mostrarMensaje('La nueva contraseña debe ser diferente');
      return;
    }

    setState(() {
      isLoading = true;
    });

    final auth = ref.read(authProvider.notifier);

    final correcto = await auth.changePassword(actual, nueva);

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    if (correcto) {
      mostrarMensaje('Contraseña cambiada correctamente');
      Navigator.pop(context);
    } else {
      mostrarMensaje(
        ref.read(authProvider).errorMessage ??
            'No se pudo cambiar la contraseña',
      );
    }
  }

  void mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resetpass'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: actualController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña actual',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: nuevaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Nueva contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: confirmarController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirmar nueva contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: isLoading ? null : cambiarPassword,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Cambiar contraseña'),
            ),
          ],
        ),
      ),
    );
  }
}