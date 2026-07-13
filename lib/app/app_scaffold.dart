import 'package:flutter/material.dart';

import '../shared/widgets/sidebar.dart';
import '../shared/widgets/top_bar.dart';

/// Responsive application shell used to frame web screens.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title = 'Capy Expense',
    this.selectedIndex = 0,
    this.floatingActionButton,
  });

  final Widget body;
  final String title;
  final int selectedIndex;
  final Widget? floatingActionButton;

  static const List<String> _menuItems = <String>[
    'Dashboard',
    'Expenses',
    'Analytics',
    'Categories',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 1024;

    if (isDesktop) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        floatingActionButton: floatingActionButton,
        body: Row(
          children: [
            Sidebar(
              selectedIndex: selectedIndex,
              items: _menuItems,
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: Column(
                children: [
                  TopBar(title: title),
                  Expanded(child: body),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: TopBar(title: title),
      floatingActionButton: floatingActionButton,
      drawer: Drawer(
        child: SafeArea(
          child: Sidebar(
            selectedIndex: selectedIndex,
            items: _menuItems,
          ),
        ),
      ),
      body: body,
    );
  }
}
