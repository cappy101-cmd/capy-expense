import 'package:hive/hive.dart';

import '../adapters/category_adapter.dart';
import '../adapters/expense_adapter.dart';

/// Central Hive registration helper for the application.
abstract final class HiveRegistry {
  static bool _initialized = false;

  /// Registers all Hive adapters required by the app.
  static void initializeHive() {
    if (_initialized) {
      return;
    }

    _registerAdapterIfNeeded(
      ExpenseAdapter.typeIdValue,
      ExpenseAdapter(),
    );
    _registerAdapterIfNeeded(
      CategoryAdapter.typeIdValue,
      CategoryAdapter(),
    );

    _initialized = true;
  }

  static void _registerAdapterIfNeeded(
    int typeId,
    TypeAdapter<dynamic> adapter,
  ) {
    if (Hive.isAdapterRegistered(typeId)) {
      return;
    }

    Hive.registerAdapter(adapter);
  }
}
