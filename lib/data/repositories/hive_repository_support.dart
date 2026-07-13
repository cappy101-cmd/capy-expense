import 'package:hive/hive.dart';

import '../hive/hive_registry.dart';

/// Shared support code for Hive-backed repositories.
///
/// This keeps box access, initialization, and validation concerns in one
/// place so individual repositories can stay focused on their own behavior.
abstract base class HiveRepositorySupport<T> {
  /// Creates a repository helper for the supplied Hive box name.
  const HiveRepositorySupport(this.boxName);

  /// Hive box name used by the repository.
  final String boxName;

  /// Opens the Hive box if needed and returns the typed instance.
  Future<Box<T>> openBox() async {
    HiveRegistry.initializeHive();

    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<T>(boxName);
    }

    return Hive.openBox<T>(boxName);
  }

  /// Returns a trimmed identifier or throws when the input is invalid.
  String requireNonEmptyId(String id, String entityName) {
    final normalizedId = id.trim();
    if (normalizedId.isEmpty) {
      throw RepositoryException('$entityName id cannot be empty.');
    }
    return normalizedId;
  }

  /// Wraps storage errors in a readable repository exception.
  Never rethrowAsRepositoryException(
    String message,
    Object error,
    StackTrace stackTrace,
  ) {
    Error.throwWithStackTrace(
      RepositoryException(message, cause: error),
      stackTrace,
    );
  }
}

/// Exception thrown when a repository operation fails.
class RepositoryException implements Exception {
  /// Creates a repository exception with an optional root cause.
  const RepositoryException(
    this.message, {
    this.cause,
  });

  /// Human-readable failure message.
  final String message;

  /// Optional underlying error that triggered this exception.
  final Object? cause;

  @override
  String toString() {
    if (cause == null) {
      return 'RepositoryException: $message';
    }
    return 'RepositoryException: $message (cause: $cause)';
  }
}
