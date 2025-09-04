import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/transaction_entity.dart';

class TransactionList extends StatelessWidget {
  final List<TransactionEntity> transactions;

  const TransactionList({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: transaction.type == TransactionType.income
                ? Colors.green
                : Colors.red,
            child: Icon(
              transaction.type == TransactionType.income
                  ? Icons.arrow_upward
                  : Icons.arrow_downward,
              color: Colors.white,
            ),
          ),
          title: Text(transaction.description),
          subtitle: Text(transaction.category?.name ?? ''),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                NumberFormat.currency(
                  locale: 'pt_BR',
                  symbol: 'R\$',
                ).format(transaction.amount),
                style: TextStyle(
                  color: transaction.type == TransactionType.income
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                DateFormat('dd/MM/yyyy').format(transaction.date),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          onTap: () {
            // TODO: Implementar navegação para detalhes da transação
          },
        );
      },
    );
  }
}
