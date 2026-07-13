import 'dart:async';
import 'package:flutter/material.dart';

class AddExpenseButton extends StatelessWidget {
  const AddExpenseButton({
    super.key,
    required this.onPressed,
  });

  final Future<void> Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      heroTag: null,
      onPressed: () => unawaited(onPressed()),
      icon: const Icon(Icons.add_rounded),
      label: const Text('Add Expense'),
    );
  }
}
