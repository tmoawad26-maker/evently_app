import 'package:flutter/cupertino.dart';

class LanguageProvider extends ChangeNotifier{
  /// state
  String lang  = 'en';
  bool  get isArabic => lang == 'ar' ? true : false;
  /// method that changed state
   void  changeLanguage() {
      lang = lang == 'en' ? 'ar' : 'en';
      notifyListeners();
    }
}