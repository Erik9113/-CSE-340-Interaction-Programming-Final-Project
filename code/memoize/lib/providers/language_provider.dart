import 'package:flutter/material.dart';

// Possibly add spanish as well here
enum AppLanguage {english, chinese, }

class LanguageProvider extends ChangeNotifier {
  AppLanguage _language = AppLanguage.english;

  AppLanguage get language => _language;
  bool get isChinese => _language == AppLanguage.chinese;

  void toggleLanguage() {
    _language = isChinese ? AppLanguage.english : AppLanguage.chinese;
    notifyListeners();
  }
}