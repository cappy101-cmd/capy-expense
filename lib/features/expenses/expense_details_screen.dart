import 'package:flutter/material.dart';

import '../../app/app_scaffold.dart';

/// Placeholder details page for an expense row.
class ExpenseDetailsScreen extends StatelessWidget {
  const ExpenseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Capy Expense',
      body: const SafeArea(
        child: Center(
          child: Text('Expense Details'),
        ),
      ),
    );
  }
}
