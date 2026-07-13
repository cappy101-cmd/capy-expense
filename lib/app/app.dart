import 'package:flutter/material.dart';

import 'theme.dart';

/// Root widget for the Capy Expense application.
class CapyExpenseApp extends StatelessWidget {
  const CapyExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Capy Expense',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
    );
  }
}

/// Initial screen shown while the application features are being built.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Capy Expense'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Welcome to Capy Expense \u{00F0}\u{0178}\u{0161}\u{20AC}',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
