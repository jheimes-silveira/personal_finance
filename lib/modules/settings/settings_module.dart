import 'package:flutter_modular/flutter_modular.dart';
import 'presentation/pages/settings_page.dart';

class SettingsModule extends Module {
  @override
  void binds(i) {
    // Aqui serão registradas as dependências do módulo settings
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const SettingsPage());
  }
}
