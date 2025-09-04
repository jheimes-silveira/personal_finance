import 'package:personal_finance/core/models/models.dart';

import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_datasource.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionDataSource _datasource;

  TransactionRepositoryImpl(this._datasource);

  @override
  Future<void> addTransaction(TransactionModel transaction) async {
    try {
      await _datasource.addTransaction(transaction);
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<List<TransactionModel>> getTransactions() async {
    return await _datasource.getTransactions();
  }

  @override
  Future<TransactionModel> getTransactionById(String id) async {
    // TODO: Implementar busca de transação por ID
    throw UnimplementedError();
  }

  @override
  Future<void> updateTransaction(TransactionModel transaction) async {
    // TODO: Implementar atualização de transação
  }

  @override
  Future<void> deleteTransaction(String id) async {
    // TODO: Implementar exclusão de transação
  }
}
