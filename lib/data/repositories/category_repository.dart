import '../models/category.dart';
import 'category_repository_interface.dart';
import 'hive_repository_support.dart';

/// Hive-backed repository for category records.
final class CategoryRepository extends HiveRepositorySupport<Category>
    implements CategoryRepositoryInterface {
  /// Creates a category repository instance.
  CategoryRepository() : super(_boxName);

  static const String _boxName = 'categories';

  /// Returns all categories in Hive insertion order.
  @override
  Future<List<Category>> getAllCategories() async {
    try {
      final box = await openBox();
      return box.values.toList();
    } catch (error, stackTrace) {
      rethrowAsRepositoryException(
        'Failed to load categories.',
        error,
        stackTrace,
      );
    }
  }

  /// Adds a new category to Hive.
  @override
  Future<void> addCategory(Category category) async {
    try {
      final normalizedId = requireNonEmptyId(category.id, 'Category');
      final box = await openBox();
      await box.put(normalizedId, category);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to add category "${category.id}".',
        error,
        stackTrace,
      );
    }
  }

  /// Updates an existing category in Hive.
  @override
  Future<void> updateCategory(Category category) async {
    try {
      final normalizedId = requireNonEmptyId(category.id, 'Category');
      final box = await openBox();

      if (!box.containsKey(normalizedId)) {
        throw RepositoryException('Category "$normalizedId" was not found.');
      }

      await box.put(normalizedId, category);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to update category "${category.id}".',
        error,
        stackTrace,
      );
    }
  }

  /// Deletes a category by id.
  @override
  Future<void> deleteCategory(String id) async {
    try {
      final normalizedId = requireNonEmptyId(id, 'Category');
      final box = await openBox();

      if (!box.containsKey(normalizedId)) {
        throw RepositoryException('Category "$normalizedId" was not found.');
      }

      await box.delete(normalizedId);
    } catch (error, stackTrace) {
      if (error is RepositoryException) {
        rethrow;
      }

      rethrowAsRepositoryException(
        'Failed to delete category "$id".',
        error,
        stackTrace,
      );
    }
  }
}
