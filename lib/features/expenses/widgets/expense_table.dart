import 'package:flutter/material.dart';

import '../../../core/utils/formatters.dart';
import 'expense_row.dart';

class ExpenseTableItem {
  const ExpenseTableItem({
    required this.title,
    required this.category,
    required this.dateTime,
    required this.amount,
    required this.note,
    required this.icon,
  });

  final String title;
  final String category;
  final DateTime dateTime;
  final num amount;
  final String note;
  final IconData icon;
}

class ExpenseTable extends StatelessWidget {
  const ExpenseTable({
    super.key,
    required this.expenses,
    required this.onRowTap,
  });

  final List<ExpenseTableItem> expenses;
  final ValueChanged<ExpenseTableItem> onRowTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 960;

        if (isWide) {
          return Card(
            elevation: 0,
            child: Column(
              children: [
                const _TableHeader(),
                const Divider(height: 1),
                ...expenses.map(
                  (expense) => Column(
                    children: [
                      ExpenseRow(
                        title: expense.title,
                        category: expense.category,
                        date: AppFormatters.formatDate(expense.dateTime),
                        amount: expense.amount,
                        note: expense.note,
                        icon: expense.icon,
                        onTap: () => onRowTap(expense),
                      ),
                      const Divider(height: 1),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: expenses
              .map(
                (expense) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    elevation: 0,
                    child: ExpenseRow(
                      title: expense.title,
                      category: expense.category,
                      date: AppFormatters.formatDate(expense.dateTime),
                      amount: expense.amount,
                      note: expense.note,
                      icon: expense.icon,
                      onTap: () => onRowTap(expense),
                    ),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _TableHeader extends StatelessWidget {
  const _TableHeader();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          const SizedBox(width: 58),
          Expanded(
            flex: 3,
            child: Text(
              'Expense',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Text('Category')),
          const SizedBox(width: 12),
          const Expanded(child: Text('Date')),
          const SizedBox(width: 12),
          const Text('Amount'),
        ],
      ),
    );
  }
}
