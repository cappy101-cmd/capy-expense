import '../models/expense.dart';
import 'expense_repository_interface.dart';
import 'hive_repository_support.dart';

/// Hive-backed repository for expense records.
final class ExpenseRepository extends HiveRepositorySupport<Expense>
    implements ExpenseRepositoryInterface {
  /// Creates an expense repository instance.
  ExpenseRepository() : super(_boxName);

  static const String _boxName = 'expenses';

  /// Returns all expenses sorted by newest first.
  @override
  Future<List<Expense>> getAllExpenses() async {
    try {
      final box = await openBox();
      final expenses = box.values.toList();

      expenses.sort((left, right) {
        final dateComparison = right.dateCreated.compareTo(left.dateCreated);
        if (dateComparison != 0) {
          return dateComparison;
        }
        return right.dateModified.compareTo(left.dateModified);
      });

      return expenses;
    } catch (error, stackTrace) {
      rethrowAsRepositoryException(
        'Failed to load expenses.',
        error,
        stackTrace,
      );
    }
  }

  /// Returns the expense with the given id, or null when it does not exist.
  @override
  Future<Expense?> getExpenseById(String id) async {
    try {
      final normalizedId = requireNonEmptyId(id, 'Expense');
      final box = await openBox();
      return box.get(normalizedId);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to load expense "$id".',
        error,
        stackTrace,
      );
    }
  }

  /// Adds a new expense to Hive.
  @override
  Future<void> addExpense(Expense expense) async {
    try {
      final box = await openBox();
      final normalizedId = requireNonEmptyId(expense.id, 'Expense');
      await box.put(normalizedId, expense);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to add expense "${expense.id}".',
        error,
        stackTrace,
      );
    }
  }

  /// Updates an existing expense in Hive.
  @override
  Future<void> updateExpense(Expense expense) async {
    try {
      final normalizedId = requireNonEmptyId(expense.id, 'Expense');
      final box = await openBox();

      if (!box.containsKey(normalizedId)) {
        throw RepositoryException('Expense "$normalizedId" was not found.');
      }

      await box.put(normalizedId, expense);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to update expense "${expense.id}".',
        error,
        stackTrace,
      );
    }
  }

  /// Deletes an expense by id.
  @override
  Future<void> deleteExpense(String id) async {
    try {
      final normalizedId = requireNonEmptyId(id, 'Expense');
      final box = await openBox();

      if (!box.containsKey(normalizedId)) {
        throw RepositoryException('Expense "$normalizedId" was not found.');
      }

      await box.delete(normalizedId);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to delete expense "$id".',
        error,
        stackTrace,
      );
    }
  }

  /// Removes every expense from the repository.
  @override
  Future<void> clearAllExpenses() async {
    try {
      final box = await openBox();
      await box.clear();
    } catch (error, stackTrace) {
      rethrowAsRepositoryException(
        'Failed to clear expenses.',
        error,
        stackTrace,
      );
    }
  }
}
