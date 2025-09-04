import 'package:sqflite/sqflite.dart';
import '001_insert_categories.dart';

class Migrations {
  static Future<void> run(Database db) async {
    await CreateCategoriesMigration.up(db);
  }
}
