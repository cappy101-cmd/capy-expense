import 'package:flutter/material.dart';

import '../../../shared/widgets/primary_button.dart';

class AddExpenseButton extends StatelessWidget {
  const AddExpenseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return const PrimaryButton(
      label: 'Add Expense',
      onPressed: _noop,
      icon: Icons.add_rounded,
    );
  }
}

void _noop() {}
