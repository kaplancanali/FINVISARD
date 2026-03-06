import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _keyLocale = 'app_locale';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isTurkish => _locale.languageCode == 'tr';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_keyLocale);
    if (code != null && (code == 'tr' || code == 'en')) {
      _locale = Locale(code);
      notifyListeners();
    }
  }

  Future<void> setLocale(Locale value) async {
    if (value.languageCode == _locale.languageCode) return;
    _locale = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLocale, value.languageCode);
    notifyListeners();
  }

  void setTurkish() => setLocale(const Locale('tr'));
  void setEnglish() => setLocale(const Locale('en'));
}
