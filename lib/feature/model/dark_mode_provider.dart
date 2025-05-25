import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UiProvider extends ChangeNotifier {
  bool isDark = false;  // Default to light mode

  // Method to toggle between dark and light modes and save the preference
  Future<void> changeTheme(bool isDarkMode) async {
    isDark = isDarkMode;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);  // Save the preference
  }

  // Initialize theme mode by loading from SharedPreferences
  Future<void> init() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isDark = prefs.getBool('isDarkMode') ?? false;  // Load the preference (default to light mode)
    notifyListeners();  // Notify listeners if the value is changed on load
  }
}


