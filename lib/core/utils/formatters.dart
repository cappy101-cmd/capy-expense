import 'package:intl/intl.dart';

import '../constants/app_constants.dart';

/// Shared formatting helpers for currency, dates, and time.
abstract final class AppFormatters {
  static final NumberFormat _currencyFormatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: AppConstants.defaultCurrencySymbol,
    decimalDigits: 0,
    name: AppConstants.defaultCurrencyCode,
  );

  static final DateFormat _dateFormatter = DateFormat('dd/MM/yyyy', 'en_IN');
  static final DateFormat _timeFormatter = DateFormat('h:mm a', 'en_IN');

  static String formatCurrency(num amount) {
    return _currencyFormatter.format(amount);
  }

  static String formatDate(DateTime date) {
    final now = DateTime.now();
    if (_isSameDate(date, now)) {
      return 'Today';
    }

    final yesterday = now.subtract(const Duration(days: 1));
    if (_isSameDate(date, yesterday)) {
      return 'Yesterday';
    }

    return _dateFormatter.format(date);
  }

  static String formatTime(DateTime time) {
    return _timeFormatter.format(time);
  }

  static String formatDateTime(DateTime date) {
    return '${formatDate(date)} \u2022 ${formatTime(date)}';
  }

  static bool _isSameDate(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }
}
