/// Shared application constants used across routing, theming, and app shell code.
abstract final class AppConstants {
  /// The public application title shown in the app bar and window metadata.
  static const String appTitle = 'Capy Expense';

  /// The default currency symbol used across mock data and UI labels.
  static const String defaultCurrencySymbol = '\u20B9';

  /// The default ISO currency code used by the application.
  static const String defaultCurrencyCode = 'INR';

  /// The initial route path for the application shell.
  static const String homePath = '/';
}
