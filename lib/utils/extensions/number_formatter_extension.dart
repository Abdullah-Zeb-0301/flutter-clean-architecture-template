extension NumberFormatterExtension on num {
  /// Formats a number to a compact string representation
  /// Example: 1000 -> 1k, 1500 -> 1.5k, 1000000 -> 1m
  String formatCompact() {
    if (this < 1000) {
      return toString();
    } else if (this < 1000000) {
      final thousands = this / 1000;
      return thousands % 1 == 0
          ? '${thousands.toInt()}k'
          : '${thousands.toStringAsFixed(1)}k';
    } else if (this < 1000000000) {
      final millions = this / 1000000;
      return millions % 1 == 0
          ? '${millions.toInt()}m'
          : '${millions.toStringAsFixed(1)}m';
    } else if (this < 1000000000000) {
      final billions = this / 1000000000;
      return billions % 1 == 0
          ? '${billions.toInt()}b'
          : '${billions.toStringAsFixed(1)}b';
    } else {
      final trillions = this / 1000000000000;
      return trillions % 1 == 0
          ? '${trillions.toInt()}t'
          : '${trillions.toStringAsFixed(1)}t';
    }
  }

  /// Formats a number as currency with compact notation
  /// Example: 1000 -> $1k, 1500000 -> $1.5m
  String formatCompactCurrency({String currencySymbol = r'$'}) {
    return '$currencySymbol${formatCompact()}';
  }
}
