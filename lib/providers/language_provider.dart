import 'package:flutter/material.dart';
import 'package:pocket_banker/core/utils/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = Locale('en');

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;
  bool get isPolish => _locale.languageCode == 'pl';
  bool get isEnglish => _locale.languageCode == 'en';

  AppLocalizations get translations => AppLocalizations(_locale.languageCode);

  LanguageProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString('language') ?? 'en';
    _locale = Locale(languageCode);
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    if (_locale.languageCode == languageCode) return;

    _locale = Locale(languageCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', languageCode);
    notifyListeners();
  }

  Future<void> toggleLanguage() async {
    final newLanguage = _locale.languageCode == 'en' ? 'pl' : 'en';
    await setLanguage(newLanguage);
  }
}
