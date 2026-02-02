import 'package:flutter/material.dart';
import 'package:notes_app/theme/theme.dart';

class ThemeProvider with ChangeNotifier{
  // initally, theme id light mode
  ThemeData _themeData = lightMode;

  // getter method to access the theme from other parts of 
  ThemeData get themeData => _themeData;

  // getter method to
  bool get isDarkMode => _themeData == darkMode;

  
  
  // setter method to set the new theme
  set themeData(ThemeData themeData){
    _themeData = themeData;
    notifyListeners();
  }

  // we will use this toogle in a switch later on
  void toggleTheme(){
    if(_themeData == lightMode){
      themeData = darkMode;
    } else{
      themeData = lightMode;
    }
  }
}