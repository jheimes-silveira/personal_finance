import 'package:flutter_modular/flutter_modular.dart';
import 'package:personal_finance/modules/shared/shared_module.dart';

import '../transactions/domain/usecases/get_transactions_usecase.dart';
import 'presentation/pages/dashboard/bloc/dashboard_bloc.dart';
import 'presentation/pages/dashboard/dashboard_page.dart';

class DashboardModule extends Module {
  @override
  List<Module> get imports => [
        SharedModule(),
      ];

  @override
  void binds(i) {
    i.addLazySingleton<DashboardBloc>(
      () => DashboardBloc(getTransactions: i<GetTransactionsUseCase>()),
    );
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => DashboardPage(bloc: context.read()));
  }
}
