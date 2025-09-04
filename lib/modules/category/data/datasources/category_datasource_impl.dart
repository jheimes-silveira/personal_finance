import 'package:personal_finance/core/database/database_helper.dart';
import 'package:personal_finance/modules/category/data/datasources/category_datasource.dart';
import 'package:personal_finance/modules/category/data/models/category_model.dart';
import 'package:sqflite/sqflite.dart';

class CategoryDataSourceImpl implements CategoryDataSource {
  final DatabaseHelper _dbHelper;

  CategoryDataSourceImpl(this._dbHelper);

  @override
  Future<List<CategoryModel>> getCategories() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('categories');
    try {
      return List.generate(maps.length, (i) {
        return CategoryModel.fromMap(maps[i]);
      });
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> addCategory(CategoryModel category) async {
    final db = await _dbHelper.database;
    await db.insert(
      'categories',
      category.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateCategory(CategoryModel category) async {
    final db = await _dbHelper.database;
    await db.update(
      'categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  @override
  Future<void> deleteCategory(String id) async {
    final db = await _dbHelper.database;
    await db.delete(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
