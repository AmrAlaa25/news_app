import 'package:flutter/foundation.dart';

class LanguageProvider extends ChangeNotifier {
  String appLanguage='en';
   void changeLanguage(String newLanguage){
    appLanguage=newLanguage;
    notifyListeners();

  }
}