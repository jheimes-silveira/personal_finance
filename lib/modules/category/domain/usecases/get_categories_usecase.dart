import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';
import 'package:personal_finance/modules/category/domain/repositories/category_repository.dart';

abstract class GetCategoriesUseCase {
  Future<List<CategoryEntity>> call();
}

class GetCategoriesUseCaseImpl implements GetCategoriesUseCase {
  final CategoryRepository _repository;

  GetCategoriesUseCaseImpl(this._repository);

  @override
  Future<List<CategoryEntity>> call() async {
    return await _repository.getCategories();
  }
}
