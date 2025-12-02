import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Themesprovider extends ChangeNotifier {
  ThemeMode _tema = ThemeMode.light;
  String _username = "";

  ThemeMode get tema => _tema;
  String get username => _username;

  bool get isDarkMode => _tema == ThemeMode.dark;

  static const String _temaKey = 'theme_key';
  static const String _usernameKey = 'username_key';

  Themesprovider() {
    _loadTema();
    _loadUsername();
  }

  // ================= LOAD THEME =================
  void _loadTema() async {
    final prefs = await SharedPreferences.getInstance();
    bool isDark = prefs.getBool(_temaKey) ?? false;

    _tema = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  // ================= SAVE THEME =================
  void toggleTheme(bool isOn) async {
    _tema = isOn ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_temaKey, isOn);

    notifyListeners();
  }

  // ================= LOAD USERNAME =================
  void _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString(_usernameKey) ?? "";
    notifyListeners();
  }

  // ================= SAVE USERNAME =================
  void saveUsername(String name) async {
    _username = name;

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_usernameKey, name);

    notifyListeners();
  }
}
