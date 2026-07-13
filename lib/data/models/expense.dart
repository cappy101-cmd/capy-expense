import 'dart:convert';

/// Immutable expense record used by the data layer and future persistence code.
class Expense {
  /// Creates a new expense record.
  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.categoryId,
    required this.note,
    required this.dateCreated,
    required this.dateModified,
  });

  /// Unique identifier for the expense.
  final String id;

  /// Human-readable expense title.
  final String title;

  /// Expense amount represented as a numeric value.
  final num amount;

  /// Identifier for the related category.
  final String categoryId;

  /// Optional note or description for the expense.
  final String note;

  /// When the expense was first created.
  final DateTime dateCreated;

  /// When the expense was last modified.
  final DateTime dateModified;

  /// Creates a copy of this expense with any supplied fields replaced.
  Expense copyWith({
    String? id,
    String? title,
    num? amount,
    String? categoryId,
    String? note,
    DateTime? dateCreated,
    DateTime? dateModified,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      note: note ?? this.note,
      dateCreated: dateCreated ?? this.dateCreated,
      dateModified: dateModified ?? this.dateModified,
    );
  }

  /// Converts this expense into a map representation.
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'amount': amount,
      'categoryId': categoryId,
      'note': note,
      'dateCreated': dateCreated.toIso8601String(),
      'dateModified': dateModified.toIso8601String(),
    };
  }

  /// Creates an expense from a map representation.
  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      amount: _parseAmount(map['amount']),
      categoryId: map['categoryId'] as String? ?? '',
      note: map['note'] as String? ?? '',
      dateCreated: _parseDateTime(map['dateCreated']),
      dateModified: _parseDateTime(map['dateModified']),
    );
  }

  /// Converts this expense into a JSON string.
  String toJson() => jsonEncode(toMap());

  /// Creates an expense from a JSON string.
  factory Expense.fromJson(String source) {
    return Expense.fromMap(jsonDecode(source) as Map<String, dynamic>);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Expense &&
            other.id == id &&
            other.title == title &&
            other.amount == amount &&
            other.categoryId == categoryId &&
            other.note == note &&
            other.dateCreated == dateCreated &&
            other.dateModified == dateModified;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      amount,
      categoryId,
      note,
      dateCreated,
      dateModified,
    );
  }

  static num _parseAmount(dynamic value) {
    if (value is num) {
      return value;
    }
    return num.tryParse('$value') ?? 0;
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is DateTime) {
      return value;
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }
}
