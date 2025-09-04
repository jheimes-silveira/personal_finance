import 'package:flutter_modular/flutter_modular.dart';
import 'presentation/pages/login_page.dart';

class AuthModule extends Module {
  @override
  void binds(i) {
    // Aqui serão registradas as dependências do módulo de autenticação
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const LoginPage());
  }
}
