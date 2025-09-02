import 'package:flutter/services.dart';

/// Reusable input formatter for currency/amount fields
/// Allows only numbers with optional decimal point and limits to 2 decimal places
class CurrencyInputFormatter {
  /// Returns the formatter for currency input (allows numbers and 2 decimal places)
  static List<TextInputFormatter> get currencyFormatter => [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ];

  /// Returns the formatter for whole numbers only (no decimals)
  static List<TextInputFormatter> get wholeNumberFormatter => [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*')),
      ];

  /// Returns the formatter for numbers with custom decimal places
  static List<TextInputFormatter> decimalFormatter(int decimalPlaces) => [
        FilteringTextInputFormatter.allow(
            RegExp(r'^\d*\.?\d{0,' '$decimalPlaces' '}')),
      ];
}
