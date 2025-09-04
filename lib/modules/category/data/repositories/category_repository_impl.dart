import 'package:personal_finance/modules/category/data/datasources/category_datasource.dart';
import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';
import 'package:personal_finance/modules/category/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryDataSource _dataSource;

  CategoryRepositoryImpl(this._dataSource);

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final categories = await _dataSource.getCategories();
    return categories.map((category) => category.toEntity()).toList();
  }

  @override
  Future<void> addCategory(CategoryEntity category) async {
    // TODO: Implementar adição de categoria
  }

  @override
  Future<void> updateCategory(CategoryEntity category) async {
    // TODO: Implementar atualização de categoria
  }

  @override
  Future<void> deleteCategory(String id) async {
    // TODO: Implementar exclusão de categoria
  }
}
