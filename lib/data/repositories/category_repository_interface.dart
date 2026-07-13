import '../models/category.dart';

/// Contract for reading and writing category records.
abstract interface class CategoryRepositoryInterface {
  /// Returns all categories.
  Future<List<Category>> getAllCategories();

  /// Adds a new category.
  Future<void> addCategory(Category category);

  /// Updates an existing category.
  Future<void> updateCategory(Category category);

  /// Deletes a category by id.
  Future<void> deleteCategory(String id);
}
