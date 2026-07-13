import 'package:hive/hive.dart';

import '../models/category.dart';

/// Manual Hive adapter for [Category].
class CategoryAdapter extends TypeAdapter<Category> {
  /// Creates a new category adapter.
  CategoryAdapter();

  /// Unique Hive type identifier for [Category].
  static const int typeIdValue = 1;

  @override
  final int typeId = typeIdValue;

  @override
  Category read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};

    for (var index = 0; index < fieldCount; index++) {
      fields[reader.readByte()] = reader.read();
    }

    return Category(
      id: fields[0] as String? ?? '',
      name: fields[1] as String? ?? '',
      icon: _readInt(fields[2]),
      color: _readInt(fields[3]),
    );
  }

  @override
  void write(BinaryWriter writer, Category obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.icon)
      ..writeByte(3)
      ..write(obj.color);
  }

  int _readInt(dynamic value) {
    if (value is int) {
      return value;
    }
    return int.tryParse('$value') ?? 0;
  }
}
