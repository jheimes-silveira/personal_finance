import 'package:personal_finance/core/models/state_model.dart';

enum TransactionModelType {
  income,
  expense;

  static TransactionModelType fromString(String value) =>
      switch (value.toLowerCase()) {
        'income' => TransactionModelType.income,
        'expense' => TransactionModelType.expense,
        _ => throw ArgumentError('Tipo de transação inválido: $value'),
      };
}

class TransactionModel {
  final String? id;
  final String userId;
  final TransactionModelType type;
  final double amount;
  final String? description;
  final String categoryId;
  final DateTime date;
  final DateTime createdAt;
  final DateTime updatedAt;
  final StateModel state;

  TransactionModel({
    this.id,
    required this.userId,
    required this.type,
    required this.amount,
    this.description,
    required this.categoryId,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
    required this.state,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'type': type.name,
      'amount': amount,
      'description': description,
      'category': categoryId,
      'date': date.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'state': state.name,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      type: TransactionModelType.values.firstWhere(
        (e) => e.name == map['type'] as String,
      ),
      amount: map['amount'] as double,
      description: map['description'] as String?,
      categoryId: map['category'] as String,
      date: DateTime.parse(map['date'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
      state: StateModel.fromString(map['state'] as String),
    );
  }

  TransactionModel copyWith({
    String? id,
    String? userId,
    TransactionModelType? type,
    double? amount,
    String? description,
    String? categoryId,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
    StateModel? state,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      state: state ?? this.state,
    );
  }
}
