import 'package:personal_finance/core/database/database_helper.dart';
import 'package:personal_finance/core/models/models.dart';
import 'package:sqflite/sqflite.dart';

abstract class TransactionDataSource {
  Future<void> addTransaction(TransactionModel transaction);
  Future<List<TransactionModel>> getTransactions();
}

class TransactionDataSourceImpl implements TransactionDataSource {
  final DatabaseHelper _databaseHelper;

  TransactionDataSourceImpl(this._databaseHelper);

  @override
  Future<void> addTransaction(TransactionModel transaction) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'transactions',
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<TransactionModel>> getTransactions() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      orderBy: 'date DESC',
    );

    return List.generate(maps.length, (i) {
      return TransactionModel.fromMap(maps[i]);
    });
  }
}
