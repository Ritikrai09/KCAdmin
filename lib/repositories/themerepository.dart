import 'package:cnattendance/data/source/datastore/preferences.dart';

class ThemeRepository {
  Preferences preferences = Preferences();

  String getTheme() {
    return preferences.getTheme();
  }

  void setTheme(int value) {
    preferences.saveTheme(value);
  }
}
