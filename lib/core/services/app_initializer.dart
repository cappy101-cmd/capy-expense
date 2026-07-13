import 'package:hive_flutter/hive_flutter.dart';

import '../../data/models/category.dart';
import '../../data/models/expense.dart';
import '../../data/hive/hive_registry.dart';

/// Performs one-time application startup work before the UI is built.
///
/// This keeps bootstrapping concerns out of [main] and provides a single
/// place to manage Hive initialization for the web application.
abstract final class AppInitializer {
  static bool _initialized = false;

  /// Initializes Hive and opens all required boxes exactly once.
  static Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    try {
      await Hive.initFlutter();
      HiveRegistry.initializeHive();

      await _openBoxIfNeeded<Expense>('expenses');
      await _openBoxIfNeeded<Category>('categories');
      await _openBoxIfNeeded<dynamic>('settings');

      _initialized = true;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        AppInitializationException(
          'Failed to initialize Capy Expense application startup.',
          cause: error,
        ),
        stackTrace,
      );
    }
  }

  static Future<void> _openBoxIfNeeded<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return;
    }

    await Hive.openBox<T>(boxName);
  }
}

/// Exception thrown when the application cannot complete startup.
class AppInitializationException implements Exception {
  /// Creates a startup exception with an optional root cause.
  const AppInitializationException(
    this.message, {
    this.cause,
  });

  /// Human-readable startup failure message.
  final String message;

  /// Optional underlying error that caused initialization to fail.
  final Object? cause;

  @override
  String toString() {
    if (cause == null) {
      return 'AppInitializationException: $message';
    }
    return 'AppInitializationException: $message (cause: $cause)';
  }
}
