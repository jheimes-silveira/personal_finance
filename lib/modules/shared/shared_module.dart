import 'package:flutter_modular/flutter_modular.dart';

import 'package:personal_finance/modules/shared/presentation/pages/welcome_page.dart';
import 'package:personal_finance/core/database/database_helper.dart';
import 'package:personal_finance/modules/transactions/data/datasources/transaction_datasource.dart';
import 'package:personal_finance/modules/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:personal_finance/modules/transactions/domain/repositories/transaction_repository.dart';
import 'package:personal_finance/modules/transactions/domain/usecases/add_transaction_usecase.dart';
import 'package:personal_finance/modules/transactions/domain/usecases/get_transactions_usecase.dart';

class SharedModule extends Module {
  @override
  void exportedBinds(i) {
    // Injeção de dependências globais
    i.addSingleton<DatabaseHelper>(DatabaseHelper.new);

    i.addSingleton<TransactionDataSource>(
      () => TransactionDataSourceImpl(i()),
    );

    i.addSingleton<TransactionRepository>(
      () => TransactionRepositoryImpl(i<TransactionDataSource>()),
    );
    i.addSingleton<AddTransactionUseCase>(
      () => AddTransactionUseCaseImpl(
        i<TransactionRepository>(),
      ),
    );
    i.addSingleton<GetTransactionsUseCase>(
      () => GetTransactionsUseCaseImpl(i<TransactionRepository>()),
    );
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const WelcomePage());
  }
}
