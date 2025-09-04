
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:design_system/design_system.dart';
import 'package:shared/shared.dart';
import '../../../../transactions/domain/entities/transaction_entity.dart';
import 'bloc/dashboard_bloc.dart';
import 'bloc/dashboard_event.dart';
import 'bloc/dashboard_state.dart';

class DashboardPage extends StatelessWidget {
  final DashboardBloc bloc;

  const DashboardPage({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DashboardBloc>(
      create: (context) => bloc..add(ChangeMonth(date: DateTime.now())),
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        title: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            return Row(
              children: [
                Expanded(
                  child: IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () {
                      final currentDate = state.currentDate;
                      context.read<DashboardBloc>().add(
                            ChangeMonth(
                              date: DateTime(
                                  currentDate.year, currentDate.month - 1),
                            ),
                          );
                    },
                  ),
                ),
                Text(
                  UtilDate.formatMonthYear(state.currentDate),
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () {
                      final currentDate = state.currentDate;
                      context.read<DashboardBloc>().add(
                            ChangeMonth(
                              date: DateTime(
                                  currentDate.year, currentDate.month + 1),
                            ),
                          );
                    },
                  ),
                ),
              ],
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.settings),
            onPressed: () {
              Navigator.of(context).pushNamed('/settings/');
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderBalance(state),
                const SizedBox(height: 16),
                _buildOverview(state),
                const SizedBox(height: 16),
                _buildTransactions(state),
              ],
            ),
          );
        },
      ),
      floatingActionButton: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return FloatingActionButton(
            onPressed: () async {
              await Navigator.of(context).pushNamed('/transactions/add');
              context.read<DashboardBloc>().add(
                    ChangeMonth(date: state.currentDate),
                  );
            },
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }

  Widget _buildHeaderBalance(DashboardState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildBalanceColumn('Inicial', state.initialBalance),
          _buildBalanceColumn('Saldo', state.currentBalance),
          _buildBalanceColumn('Prevista', state.expectedBalance),
        ],
      ),
    );
  }

  Widget _buildBalanceColumn(String label, double value) {
    return Column(
      children: [
        Text(label),
        Text('R\$ ${value.toStringAsFixed(2)}'),
      ],
    );
  }

  Widget _buildOverview(DashboardState state) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Visão geral',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildViewItem(
                      Icons.add,
                      'Receitas',
                      'R\$ ${state.income.toStringAsFixed(2)}',
                      Colors.greenAccent)),
              Expanded(
                  child: _buildViewItem(
                      Icons.remove,
                      'Despesas',
                      'R\$ ${state.expenses.toStringAsFixed(2)}',
                      Colors.redAccent)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: _buildViewItem(
                      Icons.swap_horiz,
                      'Transferências',
                      'R\$ ${state.transfers.toStringAsFixed(2)}',
                      Colors.amberAccent)),
              Expanded(
                  child: _buildViewItem(
                      Icons.credit_card,
                      'Cartões de crédito',
                      'R\$ ${state.creditCards.toStringAsFixed(2)}',
                      Colors.blueAccent)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactions(DashboardState state) {
    if (state.transactions.isEmpty) {
      return const Center(child: Text('Nenhuma transação encontrada'));
    }

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: state.transactions.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final transaction = state.transactions[index];
          return DsListTileTransaction(
            title: transaction.description,
            subtitle: transaction.category?.name ?? '',
            amount: transaction.amount,
            date: transaction.date,
            icon: transaction.type == TransactionType.income
                ? AppIcons.income
                : AppIcons.expense,
          );
        },
      ),
    );
  }

  Widget _buildViewItem(
      IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: color.withAlpha(60),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 13)),
            Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          ],
        ),
      ],
    );
  }
}
