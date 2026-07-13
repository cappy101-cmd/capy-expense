import 'dart:convert';

/// Immutable category record used by the data layer and future persistence code.
class Category {
  /// Creates a new category record.
  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  /// Unique identifier for the category.
  final String id;

  /// Display name for the category.
  final String name;

  /// Material icon identifier for the category.
  final int icon;

  /// Color value stored as an ARGB integer.
  final int color;

  /// Creates a copy of this category with any supplied fields replaced.
  Category copyWith({
    String? id,
    String? name,
    int? icon,
    int? color,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }

  /// Converts this category into a map representation.
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
    };
  }

  /// Creates a category from a map representation.
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      icon: _parseInt(map['icon']),
      color: _parseInt(map['color']),
    );
  }

  /// Converts this category into a JSON string.
  String toJson() => jsonEncode(toMap());

  /// Creates a category from a JSON string.
  factory Category.fromJson(String source) {
    return Category.fromMap(jsonDecode(source) as Map<String, dynamic>);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Category &&
            other.id == id &&
            other.name == name &&
            other.icon == icon &&
            other.color == color;
  }

  @override
  int get hashCode => Object.hash(id, name, icon, color);

  static int _parseInt(dynamic value) {
    if (value is int) {
      return value;
    }
    return int.tryParse('$value') ?? 0;
  }
}
