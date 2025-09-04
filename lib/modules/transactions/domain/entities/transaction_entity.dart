import 'package:equatable/equatable.dart';
import 'package:personal_finance/core/models/state_model.dart';
import 'package:personal_finance/core/models/transaction_model.dart';
import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';
import 'package:uuid/uuid.dart';

enum StateEntity {
  active,
  inactive,
  deleted;

  static StateEntity fromString(String value) => switch (value.toLowerCase()) {
        'active' => StateEntity.active,
        'inactive' => StateEntity.inactive,
        'deleted' => StateEntity.deleted,
        _ => throw ArgumentError('Estado inválido: $value'),
      };
}

enum TransactionType {
  income,
  expense;

  static TransactionType fromString(String value) =>
      switch (value.toLowerCase()) {
        'income' => TransactionType.income,
        'expense' => TransactionType.expense,
        _ => throw ArgumentError('Tipo de transação inválido: $value'),
      };
}

extension TransactionEntityMapper on TransactionEntity {
  TransactionModel toModel({required String userId, String? id}) {
    return TransactionModel(
      id: id ?? const Uuid().v4(),
      userId: userId,
      type: TransactionModelType.fromString(type.name),
      state: StateModel.fromString(state.name),
      amount: amount,
      description: description,
      categoryId: category?.id ?? '',
      date: date,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

class TransactionEntity extends Equatable {
  final String id;
  final String description;
  final double amount;
  final DateTime date;
  final DateTime createdAt;
  final DateTime updatedAt;
  final TransactionType type;
  final CategoryEntity? category;
  final String? subcategory;
  final String? account;
  final bool isRecurring;
  final bool isEffective;
  final StateEntity state;

  const TransactionEntity({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    this.category,
    this.subcategory,
    this.account,
    this.isRecurring = false,
    this.isEffective = true,
    this.state = StateEntity.active,
    required this.createdAt,
    required this.updatedAt,
  });
  factory TransactionEntity.model(
    TransactionModel model, {
    CategoryEntity? category,
  }) {
    return TransactionEntity(
      id: model.id ?? '',
      description: model.description ?? '',
      amount: model.amount,
      date: model.date,
      type: TransactionType.fromString(model.type.name),
      category: category,
      state: StateEntity.fromString(model.state.name),
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        description,
        amount,
        date,
        type,
        category,
        subcategory,
        account,
        isRecurring,
        isEffective,
        state,
        createdAt,
        updatedAt,
      ];
}
