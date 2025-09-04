import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:design_system/design_system.dart';

import 'core/database/database_helper.dart';
import 'core/routes/app_module.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o banco de dados local
  await DatabaseHelper().database;

  // Inicializa o Modular com o módulo principal
  Modular.init(AppModule());

  // Define a rota inicial
  Modular.setInitialRoute('/');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DsProvider(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      builder: (ThemeMode themeMode, ThemeData light, ThemeData dark) {
        return MaterialApp.router(
          title: 'Personal Finance',
          theme: light,
          darkTheme: dark,
          themeMode: themeMode,
          routerConfig: Modular.routerConfig,
        );
      },
    );
  }
}
