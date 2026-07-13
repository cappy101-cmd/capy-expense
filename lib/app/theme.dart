import 'package:flutter/material.dart';

/// Application-wide Material 3 theme definitions.
abstract final class AppTheme {
  static const Color _seedColor = Colors.teal;

  /// The default light theme used by the application shell.
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
        ),
      );
}
