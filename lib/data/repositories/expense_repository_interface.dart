import '../models/expense.dart';

/// Contract for reading and writing expense records.
abstract interface class ExpenseRepositoryInterface {
  /// Returns all expenses sorted by newest first.
  Future<List<Expense>> getAllExpenses();

  /// Returns an expense by id, or null when it does not exist.
  Future<Expense?> getExpenseById(String id);

  /// Adds a new expense.
  Future<void> addExpense(Expense expense);

  /// Updates an existing expense.
  Future<void> updateExpense(Expense expense);

  /// Deletes an expense by id.
  Future<void> deleteExpense(String id);

  /// Deletes all expenses.
  Future<void> clearAllExpenses();
}
