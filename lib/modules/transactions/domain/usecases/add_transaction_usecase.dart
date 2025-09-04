import 'package:uuid/uuid.dart';

import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

abstract class AddTransactionUseCase {
  Future<void> call(TransactionEntity transaction);
}

class AddTransactionUseCaseImpl implements AddTransactionUseCase {
  final TransactionRepository _repository;

  AddTransactionUseCaseImpl(this._repository);

  @override
  Future<void> call(TransactionEntity transaction) async {
    const userId = 'b63aa4d9-9582-4f38-bf7e-58c238f031ed';//TODO refatora para pegar usuario logado
    final transactionModel = transaction.toModel(userId: userId, id: Uuid().v4());
    await _repository.addTransaction(transactionModel);
  }
}
