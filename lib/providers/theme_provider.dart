import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global theme toggle with persistence. `true` means dark mode.
final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(false) {
    _loadTheme();
  }

  static const _darkKey = 'is_dark_mode';
  static const _legacyThemeKey = 'theme_mode';

  bool get isDarkMode => state;

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(_darkKey)) {
      state = prefs.getBool(_darkKey) ?? false;
      return;
    }
    final legacyIndex = prefs.getInt(_legacyThemeKey);
    if (legacyIndex != null && legacyIndex < ThemeMode.values.length) {
      state = ThemeMode.values[legacyIndex] == ThemeMode.dark;
      await prefs.setBool(_darkKey, state);
    }
  }

  Future<void> toggleTheme() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkKey, state);
  }
}
