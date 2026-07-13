import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../core/constants/app_constants.dart';
import '../core/router/app_router.dart';
import 'theme.dart';

/// Root widget for the Capy Expense application.
class CapyExpenseApp extends StatelessWidget {
  const CapyExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    Intl.defaultLocale = 'en_IN';

    return ProviderScope(
      child: MaterialApp.router(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: const Locale('en', 'IN'),
        supportedLocales: const <Locale>[
          Locale('en', 'IN'),
        ],
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: AppRouter.router,
      ),
    );
  }
}
