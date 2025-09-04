import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

abstract class GetTransactionsUseCase {
  Future<List<TransactionEntity>> call();
}

class GetTransactionsUseCaseImpl implements GetTransactionsUseCase {
  final TransactionRepository repository;

  GetTransactionsUseCaseImpl(this.repository);

  @override
  Future<List<TransactionEntity>> call() async {
    final models = await repository.getTransactions();

    return models.map((model) => TransactionEntity.model(model)).toList();
  }
}
