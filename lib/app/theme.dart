import 'package:flutter/material.dart';

/// Application-wide Material 3 theme definitions.
abstract final class AppTheme {
  /// The default light theme used by the application shell.
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
      );
}
