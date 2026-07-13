import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/category.dart';
import '../../../data/repositories/category_repository.dart';
import '../../../data/repositories/category_repository_interface.dart';

/// Provides the app's category repository implementation.
final categoryRepositoryProvider = Provider<CategoryRepositoryInterface>(
  (ref) => CategoryRepository(),
);

/// Manages the category list and category mutations.
final categoryProvider =
    AsyncNotifierProvider<CategoryNotifier, List<Category>>(
  CategoryNotifier.new,
);

/// Controls loading, mutation, and refresh logic for categories.
class CategoryNotifier extends AsyncNotifier<List<Category>> {
  CategoryRepositoryInterface get _repository =>
      ref.read(categoryRepositoryProvider);

  @override
  Future<List<Category>> build() async {
    return _repository.getAllCategories();
  }

  /// Reloads the latest categories from the repository.
  Future<void> refreshCategories() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repository.getAllCategories);
  }

  /// Adds a new category and refreshes the cached list.
  Future<void> addCategory(Category category) async {
    await _runMutation(() => _repository.addCategory(category));
  }

  /// Updates an existing category and refreshes the cached list.
  Future<void> updateCategory(Category category) async {
    await _runMutation(() => _repository.updateCategory(category));
  }

  /// Deletes a category and refreshes the cached list.
  Future<void> deleteCategory(String id) async {
    await _runMutation(() => _repository.deleteCategory(id));
  }

  Future<void> _runMutation(Future<void> Function() action) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(action);
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return;
    }

    await refreshCategories();
  }
}
