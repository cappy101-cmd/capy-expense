import 'package:hive/hive.dart';

import '../models/expense.dart';

/// Manual Hive adapter for [Expense].
class ExpenseAdapter extends TypeAdapter<Expense> {
  /// Creates a new expense adapter.
  ExpenseAdapter();

  /// Unique Hive type identifier for [Expense].
  static const int typeIdValue = 0;

  @override
  final int typeId = typeIdValue;

  @override
  Expense read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};

    for (var index = 0; index < fieldCount; index++) {
      fields[reader.readByte()] = reader.read();
    }

    return Expense(
      id: fields[0] as String? ?? '',
      title: fields[1] as String? ?? '',
      amount: _readAmount(fields[2]),
      categoryId: fields[3] as String? ?? '',
      note: fields[4] as String? ?? '',
      dateCreated: _readDateTime(fields[5]),
      dateModified: _readDateTime(fields[6]),
    );
  }

  @override
  void write(BinaryWriter writer, Expense obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.amount)
      ..writeByte(3)
      ..write(obj.categoryId)
      ..writeByte(4)
      ..write(obj.note)
      ..writeByte(5)
      ..write(obj.dateCreated.toIso8601String())
      ..writeByte(6)
      ..write(obj.dateModified.toIso8601String());
  }

  num _readAmount(dynamic value) {
    if (value is num) {
      return value;
    }
    return num.tryParse('$value') ?? 0;
  }

  DateTime _readDateTime(dynamic value) {
    if (value is DateTime) {
      return value;
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }
}
