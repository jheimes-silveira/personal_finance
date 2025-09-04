import 'package:flutter/material.dart';
import 'package:shared/shared.dart';
import '../../design_system.dart';

class DsListTileTransaction extends StatelessWidget {
  final String title;
  final String subtitle;
  final double amount;
  final DateTime date;
  final IconData icon;
  final bool isIncome;
  const DsListTileTransaction({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    required this.icon,
    this.isIncome = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorIncome = Ds.of(context).theme.colors.income;
    final colorExpense = Ds.of(context).theme.colors.expense;
    final color = isIncome ? colorIncome : colorExpense;

    return ListTile(
      leading: Icon(
        icon,
        color: color,
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Text(UtilFormatters.formatCurrency(amount.toDouble())),
    );
  }
}
