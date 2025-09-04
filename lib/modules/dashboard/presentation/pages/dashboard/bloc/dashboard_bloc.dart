import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../transactions/domain/usecases/get_transactions_usecase.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetTransactionsUseCase getTransactions;

  DashboardBloc({required this.getTransactions})
      : super(DashboardState(
          currentDate: DateTime.now(),
          initialBalance: 0.0,
          currentBalance: 0.0,
          expectedBalance: 0.0,
          income: 0.0,
          expenses: 0.0,
          transfers: 0.0,
          creditCards: 0.0,
        )) {
    on<LoadDashboardData>(_onLoadDashboardData);
    on<ChangeMonth>(_onChangeMonth);
    on<ErrorLoadDashboard>(_onErrorLoadDashboard);
  }

  void _onLoadDashboardData(
    LoadDashboardData event,
    Emitter<DashboardState> emit,
  ) {
    // Dados mockados
    emit(state.copyWith(
      initialBalance: 0.0,
      currentBalance: 0.0,
      expectedBalance: 0.0,
      income: 0.0,
      expenses: 0.0,
      transfers: 0.0,
      creditCards: 0.0,
      transactions: [],
    ));
  }

  void _onChangeMonth(ChangeMonth event, Emitter<DashboardState> emit) async {
    // Aqui você pode implementar a lógica para mudar o mês
    add(LoadDashboardData(date: event.date));

    try {
      final transactions = await getTransactions();
      emit(
        state.copyWith(
          transactions: transactions,
          currentDate: event.date,
        ),
      );
    } catch (e) {
      // Aqui você pode tratar o erro de acordo com sua necessidade
      print('Erro ao carregar transações: $e');
    }
  }

  void _onErrorLoadDashboard(
      ErrorLoadDashboard event, Emitter<DashboardState> emit) async {}
}
