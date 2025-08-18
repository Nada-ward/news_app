import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{

 ThemeMode ? theme =ThemeMode.light;

  void changeThemeMode(ThemeMode newTheme){
    if(theme == newTheme){
      return ;
    }else{
      theme=newTheme;
      notifyListeners();
    }
  }
   bool isDarkTheme(){
    return theme==ThemeMode.dark;
  }

}