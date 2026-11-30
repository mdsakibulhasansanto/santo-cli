import 'package:intl/intl.dart';

import '../constants/app_config.dart';

abstract final class Formatters {
  static final NumberFormat _money = NumberFormat.decimalPattern();

  /// 1861 -> ৳1,861
  static String currency(num amount) => '${AppConfig.currencySymbol}${_money.format(amount)}';

  /// Joins short pieces of text: "bKash · 6 Nov 2026".
  static const String dot = AppConfig.nameSeparator;

  /// 6 Nov 2026 (English) / ৬ নভে, ২০২৬ (Bangla).
  static String shortDate(DateTime date, String locale) => DateFormat.yMMMd(locale).format(date);
}
