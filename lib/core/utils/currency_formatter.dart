import 'package:intl/intl.dart';

abstract final class CurrencyFormatter {
  static final NumberFormat _currencyFormat = NumberFormat.currency(
    symbol: '\$',
    decimalDigits: 2,
  );

  static final NumberFormat _compactCurrencyFormat = NumberFormat.compactCurrency(
    symbol: '\$',
    decimalDigits: 1,
  );

  static final NumberFormat _quantityFormat = NumberFormat('#,##0.00');

  static String format(double amount) {
    return _currencyFormat.format(amount);
  }

  static String formatCompact(double amount) {
    return _compactCurrencyFormat.format(amount);
  }

  static String formatQuantity(double qty, [String unit = 'Kg']) {
    return '${_quantityFormat.format(qty)} $unit';
  }
}
