import 'package:flutter_modular/flutter_modular.dart';
import 'package:personal_finance/modules/category/data/datasources/category_datasource.dart';
import 'package:personal_finance/modules/category/data/datasources/category_datasource_impl.dart';
import 'package:personal_finance/modules/category/data/repositories/category_repository_impl.dart';
import 'package:personal_finance/modules/category/domain/repositories/category_repository.dart';
import 'package:personal_finance/modules/category/domain/usecases/get_categories_usecase.dart';
import 'package:personal_finance/modules/shared/shared_module.dart';

import 'domain/usecases/add_transaction_usecase.dart';
import 'presentation/pages/add_transaction/add_transaction_page.dart';
import 'presentation/pages/add_transaction/bloc/add_transaction/add_transaction_bloc.dart';

class TransactionsModule extends Module {
  @override
  List<Module> get imports => [
        SharedModule(),
      ];

  @override
  void binds(i) {
    i.add<CategoryDataSource>(CategoryDataSourceImpl.new);
    i.add<CategoryRepository>(CategoryRepositoryImpl.new);
    i.add<GetCategoriesUseCase>(GetCategoriesUseCaseImpl.new);

    i.addLazySingleton<AddTransactionBloc>(
      () => AddTransactionBloc(
        i.get<AddTransactionUseCase>(),
        i<GetCategoriesUseCase>(),
      ),
      config: BindConfig(onDispose: (bloc) => bloc.close()),
    );
  }

  @override
  void routes(r) {
    r.child('/add', child: (context) => const AddTransactionPage());
  }
}
