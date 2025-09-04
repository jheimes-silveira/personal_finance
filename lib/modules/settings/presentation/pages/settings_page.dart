import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:design_system/design_system.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Configurações',
          style: Ds.of(context).theme.textTheme.headlineLarge,
        ),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(AppIcons.profile),
            title: const Text('Perfil'),
            onTap: () {
              // TODO: Implementar navegação para perfil
            },
          ),
          ListTile(
            leading: const Icon(AppIcons.notification),
            title: const Text('Notificações'),
            onTap: () {
              // TODO: Implementar navegação para notificações
            },
          ),
          ListTile(
            leading: const Icon(AppIcons.theme),
            title: const Text('Tema'),
            onTap: () {
              // TODO: Implementar navegação para tema
            },
          ),
          ListTile(
            leading: const Icon(AppIcons.language),
            title: const Text('Idioma'),
            onTap: () {
              // TODO: Implementar navegação para idioma
            },
          ),
          ListTile(
            leading: const Icon(AppIcons.security),
            title: const Text('Segurança'),
            onTap: () {
              // TODO: Implementar navegação para segurança
            },
          ),
          ListTile(
            leading: const Icon(AppIcons.help),
            title: const Text('Ajuda'),
            onTap: () {
              // TODO: Implementar navegação para ajuda
            },
          ),
          ListTile(
            leading: const Icon(AppIcons.about),
            title: const Text('Sobre'),
            onTap: () {
              // TODO: Implementar navegação para sobre
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(AppIcons.logout),
            title: const Text('Sair'),
            onTap: () => Modular.to.navigate('/'),
          ),
        ],
      ),
    );
  }
}
