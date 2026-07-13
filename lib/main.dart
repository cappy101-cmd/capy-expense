import 'package:capy_expense/app/app.dart';
import 'package:capy_expense/core/services/app_initializer.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.initialize();
  runApp(const CapyExpenseApp());
}
