import 'package:go_router/go_router.dart';

import '../../app/home_screen.dart';
import '../constants/app_constants.dart';
import '../../features/expenses/add_expense_screen.dart';
import '../../features/expenses/expense_details_screen.dart';
import '../../features/expenses/expenses_screen.dart';

/// Central navigation configuration for the application.
abstract final class AppRouter {
  /// The app's single-route router used by the shell for now.
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.homePath,
    routes: <RouteBase>[
      GoRoute(
        path: AppConstants.homePath,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/expenses',
        builder: (context, state) => const ExpensesScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const AddExpenseScreen(),
          ),
          GoRoute(
            path: 'details',
            builder: (context, state) => const ExpenseDetailsScreen(),
          ),
        ],
      ),
    ],
  );
}
