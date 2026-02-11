class AppFormatters {
  /// Formatowanie ceny:
  /// Duże liczby: 1.5M, 100K
  /// Normalne: 1234.56
  /// Małe: 0.000045
  static String smartPrice(double value, String currencySymbol) {
    if (value == 0) return '${currencySymbol}0.00';

    if (value >= 1000000) {
      return '$currencySymbol${(value / 1000000).toStringAsFixed(2)}M';
    } else if (value >= 100000) {
      return '$currencySymbol${(value / 1000).toStringAsFixed(1)}K';
    } else if (value < 1 && value > 0) {
      // groszowe do 8 miejsc usuwamy końcowe zera chyba że wynik to 0.
      String formatted = value.toStringAsFixed(8);
      // Usuwamy zera z końca zostawiamy jedno jeśli po kropce są same zera (np 0.0000)
      formatted = formatted.replaceAll(RegExp(r'0*$'), '');
      if (formatted.endsWith('.')) formatted += '00';
      return '$currencySymbol$formatted';
    } else {
      return '$currencySymbol${value.toStringAsFixed(2)}';
    }
  }

  /// Formatowanie ilości
  static String smartQuantity(double value) {
    if (value == 0) return '0';

    if (value >= 10000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    } else if (value < 0.001) {
      String formatted = value
          .toStringAsFixed(8)
          .replaceAll(RegExp(r'0*$'), '');
      if (formatted.endsWith('.')) {
        formatted = formatted.substring(0, formatted.length - 1);
      }
      return formatted;
    } else {
      // Dla liczb całkowitych bez miejsc po przecinku
      return value.toStringAsFixed(value % 1 == 0 ? 0 : 4);
    }
  }
}
