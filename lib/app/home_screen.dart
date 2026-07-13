import 'package:flutter/material.dart';

import '../features/dashboard/dashboard_screen.dart';

/// Backward-compatible home entry point for the router.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DashboardScreen();
  }
}
