
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tp06_dap_szwarcer_5lc/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi perfil'),
      ),
      body: user == null
          ? const Center(
              child: Text('No hay un usuario conectado'),
            )
          : Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircleAvatar(
                        radius: 55,
                        child: Icon(
                          Icons.person,
                          size: 60,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        user.displayName?.isEmpty ?? true
                            ? 'Usuario'
                            : user.displayName!,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('Correo electrónico'),
                        subtitle: Text(user.email ?? ''),
                      ),
                      const ListTile(
                        leading: Icon(Icons.location_on),
                        title: Text('Dirección'),
                        subtitle: Text('Sin dirección registrada'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}