import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:personal_finance/modules/category/domain/usecases/get_categories_usecase.dart';
import 'package:personal_finance/modules/transactions/domain/entities/transaction_entity.dart';
import 'package:shared/shared.dart';
import 'package:uuid/uuid.dart';
import 'package:design_system/design_system.dart';
import '../../../../../domain/usecases/add_transaction_usecase.dart';
import 'add_transaction_event.dart';
import 'add_transaction_state.dart';

class AddTransactionBloc
    extends Bloc<AddTransactionEvent, AddTransactionState> {
  final AddTransactionUseCase _addTransactionUsecase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  AddTransactionBloc(this._addTransactionUsecase, this._getCategoriesUseCase)
      : super(AddTransactionState(date: DateTime.now())) {
    on<UpdateDescriptionEvent>(_onUpdateDescription);
    on<UpdateAmountEvent>(_onUpdateAmount);
    on<UpdateDateEvent>(_onUpdateDate);
    on<UpdateCategorySelectedEvent>(_onUpdateCategorySelectedEvent);
    on<GetCategoryEvent>(_onGetCategory);
    on<UpdateSubcategoryEvent>(_onUpdateSubcategory);
    on<UpdateAccountEvent>(_onUpdateAccount);
    on<UpdateRecurringEvent>(_onUpdateRecurring);
    on<UpdateEffectiveEvent>(_onUpdateEffective);
    on<SaveTransactionEvent>(_onSaveTransaction);
  }

  void _onUpdateDescription(
    UpdateDescriptionEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(description: event.description));
  }

  void _onUpdateAmount(
    UpdateAmountEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(amount: event.amount));
  }

  void _onUpdateDate(
    UpdateDateEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(date: event.date));
  }

  void _onUpdateCategorySelectedEvent(
    UpdateCategorySelectedEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(category: event.category));
  }

  void _onUpdateSubcategory(
    UpdateSubcategoryEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(subcategory: event.subcategory));
  }

  void _onGetCategory(
    GetCategoryEvent event,
    Emitter<AddTransactionState> emit,
  ) async {
    final categories = await _getCategoriesUseCase();
  
    if (state.category == null && categories.isNotEmpty) {
      emit(state.copyWith(category: categories.first));
    }
    emit(state.copyWith(categories: categories));
  }

  void _onUpdateAccount(
    UpdateAccountEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(account: event.account));
  }

  void _onUpdateRecurring(
    UpdateRecurringEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(isRecurring: event.isRecurring));
  }

  void _onUpdateEffective(
    UpdateEffectiveEvent event,
    Emitter<AddTransactionState> emit,
  ) {
    emit(state.copyWith(isEffective: event.isEffective));
  }

  Future<void> _onSaveTransaction(
    SaveTransactionEvent event,
    Emitter<AddTransactionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true, error: null));
      final now = UtilDate.now();

      final transaction = TransactionEntity(
        id: const Uuid().v4(),
        description: state.description,
        amount: state.amount,
        date: state.date,
        type: event.type,
        category: state.category,
        subcategory: state.subcategory,
        account: state.account,
        isRecurring: state.isRecurring,
        isEffective: state.isEffective,
        createdAt: now,
        updatedAt: now,
      );

      await _addTransactionUsecase(transaction);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
