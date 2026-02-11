import 'package:flutter/material.dart';

class CurrencyProvider extends ChangeNotifier {
  bool _isPLN = false; // Domyślnie USD

  bool get isPLN => _isPLN;
  String get currencySymbol => _isPLN ? 'zł' : '\$';
  String get currencyCode => _isPLN ? 'PLN' : 'USD';
  double get exchangeRate => _isPLN ? 4.0 : 1.0;

  void toggleCurrency() {
    _isPLN = !_isPLN;
    notifyListeners();
  }
}
