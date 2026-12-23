
import 'package:material_ui/material_ui.dart';
class ThemeProvider extends ChangeNotifier {
  ThemeMode appTheme=ThemeMode.dark;
  void changeTheme(ThemeMode newTheme){
    appTheme=newTheme;
    notifyListeners();
  }
  bool isDark(){
    return appTheme==ThemeMode.dark ;
  }

}