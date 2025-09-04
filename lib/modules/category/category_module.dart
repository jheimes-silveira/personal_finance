import 'package:flutter_modular/flutter_modular.dart';
import 'package:personal_finance/core/database/database_helper.dart';
import 'package:personal_finance/modules/shared/shared_module.dart';
import 'data/datasources/category_datasource.dart';
import 'data/datasources/category_datasource_impl.dart';
import 'data/repositories/category_repository_impl.dart';
import 'domain/repositories/category_repository.dart';
import 'domain/usecases/get_categories_usecase.dart';

import 'presentation/pages/category_page.dart';

class CategoryModule extends Module {
  @override
  List<Module> get imports => [
        SharedModule(),
      ];

  @override
  void binds(Injector i) {
    i.addSingleton<DatabaseHelper>(DatabaseHelper.new);
    i.add<CategoryDataSource>(CategoryDataSourceImpl.new);
    i.add<CategoryRepository>(CategoryRepositoryImpl.new);
    i.add<GetCategoriesUseCase>(GetCategoriesUseCaseImpl.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const CategoryPage());
  }
}
