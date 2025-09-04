import 'package:equatable/equatable.dart';
import '../../../../../transactions/domain/entities/transaction_entity.dart';

class DashboardState extends Equatable { 
  final DateTime currentDate;
  final double initialBalance;
  final double currentBalance;
  final double expectedBalance;
  final double income;
  final double expenses;
  final double transfers;
  final double creditCards;
  final List<TransactionEntity> transactions;
  final bool isLoading;
  final bool isError;

const DashboardState({
  required this.currentDate,
  required this.initialBalance,
  required this.currentBalance,
  required this.expectedBalance,
  required this.income,
  required this.expenses,
  required this.transfers,
  required this.creditCards,
  this.transactions = const [],
  this.isLoading = false,
  this.isError = false,
    });
  DashboardState copyWith({
    double? initialBalance,
    double? currentBalance,
    double? expectedBalance,
    double? income,
    double? expenses,
    double? transfers,
    double? creditCards,
    List<TransactionEntity>? transactions,
    DateTime? currentDate,
    bool? isLoading,
    bool? isError,
  }) {
    return DashboardState(
      currentDate: currentDate ?? this.currentDate,
      initialBalance: initialBalance ?? this.initialBalance,
      currentBalance: currentBalance ?? this.currentBalance,
      expectedBalance: expectedBalance ?? this.expectedBalance,
      income: income ?? this.income,
      expenses: expenses ?? this.expenses,
      transfers: transfers ?? this.transfers,
      creditCards: creditCards ?? this.creditCards,
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
    );
  }

  @override
  List<Object?> get props => [
        currentDate,
        initialBalance,
        currentBalance,
        expectedBalance,
        income,
        expenses,
        transfers,
        creditCards,
        transactions,
        isLoading,
        isError,
      ];
}
