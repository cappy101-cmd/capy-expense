import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_scaffold.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/category.dart';
import '../../data/models/expense.dart';
import '../expenses/providers/category_provider.dart';
import '../expenses/providers/expense_provider.dart';
import '../expenses/widgets/add_expense_button.dart';
import 'widgets/balance_card.dart';
import 'widgets/summary_card.dart';
import 'widgets/transaction_tile.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width >= 1200 ? 40.0 : 20.0;
    final contentWidth = width >= 1200 ? 1100.0 : double.infinity;
    final expensesState = ref.watch(expenseProvider);
    final categoriesState = ref.watch(categoryProvider);

    return AppScaffold(
      title: 'Capy Expense',
      selectedIndex: 0,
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
              'Unable to load dashboard data.',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.error,
              ),
            ),
          ),
          data: (expenses) {
            final categories = categoriesState.asData?.value ?? const <Category>[];
            final summaryItems = _buildSummaryItems(expenses);
            final transactions = _buildTransactions(expenses, categories);

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentWidth),
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    20,
                    horizontalPadding,
                    24,
                  ),
                  children: <Widget>[
                    _GreetingSection(
                      title: 'Good Evening',
                      subtitle: 'Welcome back!',
                      titleStyle: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                      subtitleStyle: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    BalanceCard(
                      label: 'Total Balance',
                      amount: summaryItems.totalBalance,
                      helperText: 'Available Balance',
                    ),
                    const SizedBox(height: 20),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 520;
                        if (isWide) {
                          return Row(
                            children: summaryItems.cards
                                .map(
                                  (item) => Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        right:
                                            item == summaryItems.cards.last
                                                ? 0
                                                : 12,
                                      ),
                                      child: SummaryCard(
                                        title: item.title,
                                        amount: item.amount,
                                        icon: item.icon,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          );
                        }

                        return Column(
                          children: summaryItems.cards
                              .map(
                                (item) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: SummaryCard(
                                    title: item.title,
                                    amount: item.amount,
                                    icon: item.icon,
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Text(
                          'Recent Transactions',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${transactions.length} items',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...transactions.map(
                      (transaction) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TransactionTile(
                          title: transaction.title,
                          subtitle: transaction.subtitle,
                          amount: transaction.amount,
                          icon: transaction.icon,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  _SummaryDataBundle _buildSummaryItems(List<Expense> expenses) {
    final totalExpenses =
        expenses.fold<num>(0, (sum, expense) => sum + expense.amount);
    final totalIncome = totalExpenses * 2;
    final totalBalance = totalIncome - totalExpenses;

    return _SummaryDataBundle(
      totalBalance: totalBalance,
      cards: <_SummaryData>[
        _SummaryData(
          title: 'Income',
          amount: totalIncome,
          icon: Icons.trending_up_rounded,
        ),
        _SummaryData(
          title: 'Expenses',
          amount: totalExpenses,
          icon: Icons.trending_down_rounded,
        ),
        _SummaryData(
          title: 'Savings',
          amount: totalBalance,
          icon: Icons.savings_rounded,
        ),
      ],
    );
  }

  List<_TransactionData> _buildTransactions(
    List<Expense> expenses,
    List<Category> categories,
  ) {
    return expenses.take(5).map((expense) {
      final category = _findCategory(categories, expense.categoryId);
      return _TransactionData(
        title: expense.title,
        subtitle: AppFormatters.formatDateTime(expense.dateCreated),
        amount: expense.amount,
        icon: category?.iconData ?? Icons.payments_rounded,
      );
    }).toList();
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

class _GreetingSection extends StatelessWidget {
  const _GreetingSection({
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    required this.subtitleStyle,
  });

  final String title;
  final String subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: titleStyle),
        const SizedBox(height: 6),
        Text(subtitle, style: subtitleStyle),
      ],
    );
  }
}

class _SummaryData {
  const _SummaryData({
    required this.title,
    required this.amount,
    required this.icon,
  });

  final String title;
  final num amount;
  final IconData icon;
}

class _SummaryDataBundle {
  const _SummaryDataBundle({
    required this.totalBalance,
    required this.cards,
  });

  final num totalBalance;
  final List<_SummaryData> cards;
}

class _TransactionData {
  const _TransactionData({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final num amount;
  final IconData icon;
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
