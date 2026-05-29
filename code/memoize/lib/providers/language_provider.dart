import 'package:flutter/material.dart';

enum AppLanguage {english, chinese, }

// Manages the app state's language
// Uses a change notifier so widgets can listen for changes and rebuild
class LanguageProvider extends ChangeNotifier {
  AppLanguage _language = AppLanguage.english;

  AppLanguage get language => _language;
  bool get isChinese => _language == AppLanguage.chinese;

  void toggleLanguage() {
    _language = isChinese ? AppLanguage.english : AppLanguage.chinese;
    notifyListeners();
  }
}