import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_scaffold.dart';
import '../../data/models/category.dart';
import 'providers/category_provider.dart';
import 'providers/expense_provider.dart';
import 'widgets/add_expense_button.dart';
import 'widgets/expense_filters.dart';
import 'widgets/expense_table.dart';

class ExpensesScreen extends ConsumerWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final expensesState = ref.watch(expenseProvider);
    final categoriesState = ref.watch(categoryProvider);

    return AppScaffold(
      title: 'Capy Expense',
      selectedIndex: 1,
      floatingActionButton: AddExpenseButton(
        onPressed: () async {
          final saved = await context.push<bool>('/expenses/add');
          if (saved == true && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Expense added successfully.')),
            );
          }
        },
      ),
      body: SafeArea(
        child: expensesState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, stackTrace) => Center(
            child: Text(
              'Unable to load expenses.',
              style: textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          data: (expenses) {
            final categories = categoriesState.asData?.value ?? const <Category>[];

            return ListView(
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
                  ],
                ),
                const SizedBox(height: 20),
                const ExpenseFilters(),
                const SizedBox(height: 20),
                ExpenseTable(
                  expenses: expenses.map((expense) {
                    final category = _findCategory(categories, expense.categoryId);
                    return ExpenseTableItem(
                      title: expense.title,
                      category: category?.name ?? 'Uncategorized',
                      dateTime: expense.dateCreated,
                      amount: expense.amount,
                      note: expense.note,
                      icon: category?.iconData ?? Icons.payments_rounded,
                    );
                  }).toList(),
                  onRowTap: (expense) {
                    context.go('/expenses/details');
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Category? _findCategory(List<Category> categories, String categoryId) {
    for (final category in categories) {
      if (category.id == categoryId) {
        return category;
      }
    }
    return null;
  }
}

extension on Category {
  IconData get iconData {
    switch (icon) {
      case 0xe56d:
        return Icons.restaurant_rounded;
      case 0xe531:
        return Icons.directions_bus_rounded;
      case 0xe547:
        return Icons.shopping_bag_rounded;
      case 0xe533:
        return Icons.local_drink_rounded;
      case 0xe02c:
        return Icons.movie_rounded;
      default:
        return Icons.category_rounded;
    }
  }
}
