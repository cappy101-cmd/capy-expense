import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_scaffold.dart';
import 'widgets/add_expense_button.dart';
import 'widgets/expense_filters.dart';
import 'widgets/expense_table.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final now = DateTime.now();
    final expenses = <ExpenseTableItem>[
      ExpenseTableItem(
        title: 'Food',
        category: 'Dining',
        dateTime: now,
        amount: 420,
        note: 'Lunch with colleagues',
        icon: Icons.restaurant_rounded,
      ),
      ExpenseTableItem(
        title: 'Transport',
        category: 'Travel',
        dateTime: now.subtract(const Duration(days: 1)),
        amount: 180,
        note: 'Ride share to office',
        icon: Icons.directions_bus_rounded,
      ),
      ExpenseTableItem(
        title: 'Shopping',
        category: 'Groceries',
        dateTime: DateTime(now.year, now.month, 10, 18, 10),
        amount: 1240,
        note: 'Household essentials',
        icon: Icons.shopping_bag_rounded,
      ),
      ExpenseTableItem(
        title: 'Cold Drinks',
        category: 'Snacks',
        dateTime: DateTime(now.year, now.month, 9, 16, 5),
        amount: 160,
        note: 'Drinks and snacks',
        icon: Icons.local_drink_rounded,
      ),
      ExpenseTableItem(
        title: 'Entertainment',
        category: 'Leisure',
        dateTime: DateTime(now.year, now.month, 8, 20, 45),
        amount: 650,
        note: 'Movie tickets',
        icon: Icons.movie_rounded,
      ),
      ExpenseTableItem(
        title: 'Health',
        category: 'Medical',
        dateTime: DateTime(now.year, now.month, 6, 9, 15),
        amount: 980,
        note: 'Pharmacy purchase',
        icon: Icons.medical_services_rounded,
      ),
    ];

    return AppScaffold(
      title: 'Capy Expense',
      selectedIndex: 1,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Expenses',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const AddExpenseButton(),
              ],
            ),
            const SizedBox(height: 20),
            const ExpenseFilters(),
            const SizedBox(height: 20),
            ExpenseTable(
              expenses: expenses,
              onRowTap: (expense) {
                context.go('/expenses/details');
              },
            ),
          ],
        ),
      ),
    );
  }
}
