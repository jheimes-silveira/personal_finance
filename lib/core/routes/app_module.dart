import 'package:flutter_modular/flutter_modular.dart';

import '../../modules/auth/auth_module.dart';
import '../../modules/dashboard/dashboard_module.dart';
import '../../modules/settings/settings_module.dart';
import '../../modules/shared/shared_module.dart';
import '../../modules/transactions/transactions_module.dart';

class AppModule extends Module {
  @override
  void routes(r) {
    // Módulo compartilhado (deve ser carregado primeiro)
    r.module('/', module: SharedModule());

    // Rota inicial (login)
    r.module('/auth', module: AuthModule());

    // Rotas protegidas (requerem autenticação)
    r.module('/dashboard', module: DashboardModule());
    r.module('/transactions', module: TransactionsModule());
    r.module('/settings', module: SettingsModule());
  }
}
