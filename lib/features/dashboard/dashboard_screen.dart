import 'package:flutter/material.dart';

import '../../app/app_scaffold.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/primary_button.dart';
import 'widgets/balance_card.dart';
import 'widgets/summary_card.dart';
import 'widgets/transaction_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width >= 1200 ? 40.0 : 20.0;
    final contentWidth = width >= 1200 ? 1100.0 : double.infinity;
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day)
        .subtract(const Duration(days: 1));
    final yesterdayMorning = DateTime(
      yesterday.year,
      yesterday.month,
      yesterday.day,
      10,
      15,
    );

    final summaryItems = <_SummaryData>[
      const _SummaryData(
        title: 'Income',
        amount: 18450,
        icon: Icons.arrow_downward_rounded,
      ),
      const _SummaryData(
        title: 'Expenses',
        amount: 7820,
        icon: Icons.arrow_upward_rounded,
      ),
      const _SummaryData(
        title: 'Savings',
        amount: 10630,
        icon: Icons.savings_rounded,
      ),
    ];

    final transactions = <_TransactionData>[
      _TransactionData(
        title: 'Food',
        subtitle: AppFormatters.formatDateTime(
          DateTime(now.year, now.month, now.day, 14, 30),
        ),
        amount: 420,
        icon: Icons.restaurant_rounded,
      ),
      _TransactionData(
        title: 'Transport',
        subtitle: AppFormatters.formatDateTime(
          yesterdayMorning,
        ),
        amount: 180,
        icon: Icons.directions_bus_rounded,
      ),
      _TransactionData(
        title: 'Shopping',
        subtitle: AppFormatters.formatDateTime(
          DateTime(now.year, now.month, 10, 18, 10),
        ),
        amount: 1240,
        icon: Icons.shopping_bag_rounded,
      ),
      _TransactionData(
        title: 'Cold Drinks',
        subtitle: AppFormatters.formatDateTime(
          DateTime(now.year, now.month, 9, 16, 5),
        ),
        amount: 160,
        icon: Icons.local_drink_rounded,
      ),
      _TransactionData(
        title: 'Entertainment',
        subtitle: AppFormatters.formatDateTime(
          DateTime(now.year, now.month, 8, 20, 45),
        ),
        amount: 650,
        icon: Icons.movie_rounded,
      ),
    ];

    return AppScaffold(
      title: 'Capy Expense',
      selectedIndex: 0,
      body: SafeArea(
        child: Center(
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
                  amount: 10630,
                  helperText: 'Available Balance',
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 520;
                    if (isWide) {
                      return Row(
                        children: summaryItems
                            .map(
                              (item) => Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: item == summaryItems.last ? 0 : 12,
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
                      children: summaryItems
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
                      '5 items',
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
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: PrimaryButton(
                    label: 'Add Expense',
                    onPressed: () {},
                    icon: Icons.add_rounded,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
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
