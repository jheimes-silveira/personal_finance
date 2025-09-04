import 'package:equatable/equatable.dart';
import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';

class AddTransactionState extends Equatable {
  final String description;
  final double amount;
  final DateTime date;
  final CategoryEntity? category;
  final String subcategory;
  final String account;
  final bool isRecurring;
  final bool isEffective;
  final bool isLoading;
  final String? error;
  final List<CategoryEntity> categories;

  const AddTransactionState({
    required this.date,
    this.description = '',
    this.categories = const [],
    this.amount = 0.0,
    this.category,
    this.subcategory = 'Outros',
    this.account = 'Minha Conta Corrente',
    this.isRecurring = false,
    this.isEffective = true,
    this.isLoading = false,
    this.error,
  });

  AddTransactionState copyWith({
    String? description,
    double? amount,
    DateTime? date,
    CategoryEntity? category,
    String? subcategory,
    String? account,
    bool? isRecurring,
    bool? isEffective,
    bool? isLoading,
    String? error,
    List<CategoryEntity>? categories,
  }) {
    return AddTransactionState(
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
      account: account ?? this.account,
      isRecurring: isRecurring ?? this.isRecurring,
      isEffective: isEffective ?? this.isEffective,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      categories: categories ?? this.categories,
    );
  }

  @override
  List<Object?> get props => [
        description,
        amount,
        date,
        category,
        subcategory,
        account,
        isRecurring,
        isEffective,
        isLoading,
        error,
        categories,
      ];
}
