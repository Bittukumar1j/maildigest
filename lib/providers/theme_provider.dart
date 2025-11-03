import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ThemeProvider with ChangeNotifier {
  static const String _themeKey = 'theme_mode';

  bool _isDarkMode = false;
  ThemeMode _themeMode = ThemeMode.light;

  // Getters
  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadThemePreference();
  }

  // Load theme preference from storage
  Future<void> _loadThemePreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeKey);

      if (savedTheme != null) {
        _isDarkMode = savedTheme == 'dark';
        _themeMode = _isDarkMode ? ThemeMode.dark : ThemeMode.light;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading theme preference: $e');
    }
  }

  // Toggle theme
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    _themeMode = _isDarkMode ? ThemeMode.dark : ThemeMode.light;

    await _saveThemePreference();
    notifyListeners();
  }

  // Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    _isDarkMode = mode == ThemeMode.dark;

    await _saveThemePreference();
    notifyListeners();
  }

  // Set light theme
  Future<void> setLightTheme() async {
    _isDarkMode = false;
    _themeMode = ThemeMode.light;

    await _saveThemePreference();
    notifyListeners();
  }

  // Set dark theme
  Future<void> setDarkTheme() async {
    _isDarkMode = true;
    _themeMode = ThemeMode.dark;

    await _saveThemePreference();
    notifyListeners();
  }

  // Set system theme
  Future<void> setSystemTheme() async {
    _themeMode = ThemeMode.system;

    await _saveThemePreference();
    notifyListeners();
  }

  // Save theme preference
  Future<void> _saveThemePreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeString = _isDarkMode ? 'dark' : 'light';
      await prefs.setString(_themeKey, themeString);
    } catch (e) {
      debugPrint('Error saving theme preference: $e');
    }
  }
}
