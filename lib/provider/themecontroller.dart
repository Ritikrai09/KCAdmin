import 'package:cnattendance/utils/apptheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../repositories/themerepository.dart';

//dark - 0
//light - 1
//custom - 2
enum ThemeColor { dark, light, custom }

class ThemeController extends ChangeNotifier {
  var theme = ThemeColor.custom;
  var cardColor = AppTheme().darkcardColor;
  var textColor = AppTheme().darkTextColor;
  var dropdownColor = AppTheme().darkcardColor;

  final repository = ThemeRepository();

  void setTheme(int themeIndex) {
    switch (themeIndex) {
      case 0:
        theme = ThemeColor.dark;
        break;
      case 1:
        theme = ThemeColor.light;
        break;
      case 2:
        theme = ThemeColor.custom;
        break;
      default:
        theme = ThemeColor.custom;
        break;
    }
    repository.setTheme(themeIndex);
    cardColor = getCardColor();
    textColor = getTextColor();
    dropdownColor = getDropdownColor();
    notifyListeners();
  }

  ThemeColor getTheme() {
    return theme;
  }

  void loadTheme() {
    final themeValue = repository.getTheme();

    switch (int.tryParse(themeValue) ?? 0) {
      case 0:
        theme = ThemeColor.dark;
        Get.changeThemeMode(ThemeMode.dark);
        break;
      case 1:
        theme = ThemeColor.light;
        Get.changeThemeMode(ThemeMode.light);
        break;
      case 2:
        theme = ThemeColor.custom;
        Get.changeThemeMode(ThemeMode.dark);
        break;
      default:
        theme = ThemeColor.custom;
        Get.changeThemeMode(ThemeMode.dark);
        break;
    }
    cardColor = getCardColor();
    textColor = getTextColor();
    dropdownColor = getDropdownColor();
    notifyListeners();
  }

  Color getTextColor() {
    return theme == ThemeColor.light
        ? AppTheme().lightTextColor
        : AppTheme().darkTextColor;
  }

  Color getCardColor() {
    return theme == ThemeColor.light
        ? AppTheme().lightcardColor
        : AppTheme().darkcardColor;
  }

  Color getDropdownColor() {
    return theme == ThemeColor.light
        ? Colors.black.withValues(alpha: .05)
        : Colors.white;
  }
}
