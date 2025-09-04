import 'package:equatable/equatable.dart';
import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';
import '../../../../../domain/entities/transaction_entity.dart';

abstract class AddTransactionEvent extends Equatable {
  const AddTransactionEvent();

  @override
  List<Object?> get props => [];
}

class UpdateDescriptionEvent extends AddTransactionEvent {
  final String description;

  const UpdateDescriptionEvent(this.description);

  @override
  List<Object?> get props => [description];
}

class UpdateAmountEvent extends AddTransactionEvent {
  final double amount;

  const UpdateAmountEvent(this.amount);

  @override
  List<Object?> get props => [amount];
}

class UpdateDateEvent extends AddTransactionEvent {
  final DateTime date;

  const UpdateDateEvent(this.date);

  @override
  List<Object?> get props => [date];
}

class UpdateCategorySelectedEvent extends AddTransactionEvent {
  final CategoryEntity category;

  const UpdateCategorySelectedEvent(this.category);

  @override
  List<Object?> get props => [category];
}

class GetCategoryEvent extends AddTransactionEvent {}

class UpdateSubcategoryEvent extends AddTransactionEvent {
  final String subcategory;

  const UpdateSubcategoryEvent(this.subcategory);

  @override
  List<Object?> get props => [subcategory];
}

class UpdateAccountEvent extends AddTransactionEvent {
  final String account;

  const UpdateAccountEvent(this.account);

  @override
  List<Object?> get props => [account];
}

class UpdateRecurringEvent extends AddTransactionEvent {
  final bool isRecurring;

  const UpdateRecurringEvent(this.isRecurring);

  @override
  List<Object?> get props => [isRecurring];
}

class UpdateEffectiveEvent extends AddTransactionEvent {
  final bool isEffective;

  const UpdateEffectiveEvent(this.isEffective);

  @override
  List<Object?> get props => [isEffective];
}

class SaveTransactionEvent extends AddTransactionEvent {
  final TransactionType type;

  const SaveTransactionEvent({required this.type});

  @override
  List<Object?> get props => [type];
}
