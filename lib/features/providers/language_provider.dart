import 'package:flutter/cupertino.dart';

class LanguageProvider extends ChangeNotifier {
  /// state
  String lang = 'en';

  /// method that changed state
  void changeLanguage() {
    lang = lang == 'en' ? 'ar' : 'en';
    notifyListeners();
  }
}
