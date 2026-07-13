import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/expense.dart';
import '../../../data/repositories/expense_repository.dart';
import '../../../data/repositories/expense_repository_interface.dart';

/// Provides the app's expense repository implementation.
final expenseRepositoryProvider = Provider<ExpenseRepositoryInterface>(
  (ref) => ExpenseRepository(),
);

/// Manages the expense list and expense mutations.
final expenseProvider =
    AsyncNotifierProvider<ExpenseNotifier, List<Expense>>(
  ExpenseNotifier.new,
);

/// Controls loading, mutation, and refresh logic for expenses.
class ExpenseNotifier extends AsyncNotifier<List<Expense>> {
  ExpenseRepositoryInterface get _repository =>
      ref.read(expenseRepositoryProvider);

  @override
  Future<List<Expense>> build() async {
    return _repository.getAllExpenses();
  }

  /// Reloads the latest expenses from the repository.
  Future<void> refreshExpenses() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repository.getAllExpenses);
  }

  /// Adds a new expense and refreshes the cached list.
  Future<void> addExpense(Expense expense) async {
    await _runMutation(() => _repository.addExpense(expense));
  }

  /// Updates an existing expense and refreshes the cached list.
  Future<void> updateExpense(Expense expense) async {
    await _runMutation(() => _repository.updateExpense(expense));
  }

  /// Deletes an expense and refreshes the cached list.
  Future<void> deleteExpense(String id) async {
    await _runMutation(() => _repository.deleteExpense(id));
  }

  Future<void> _runMutation(Future<void> Function() action) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(action);
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return;
    }

    await refreshExpenses();
  }
}
