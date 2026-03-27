import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService extends GetxService {
  late SharedPreferences _prefs;
  
  // Observables
  final isDarkMode = false.obs;
  final currencySymbol = '₹'.obs;

  static Future<SettingsService> init() async {
    final service = SettingsService();
    await service._loadSettings();
    return service;
  }

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    
    // Load Dark Mode
    isDarkMode.value = _prefs.getBool('isDarkMode') ?? false;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);

    // Load Currency
    currencySymbol.value = _prefs.getString('currency') ?? '₹';
  }

  Future<void> toggleDarkMode(bool isDark) async {
    isDarkMode.value = isDark;
    Get.changeThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
    await _prefs.setBool('isDarkMode', isDark);
  }

  Future<void> updateCurrency(String newCurrency) async {
    currencySymbol.value = newCurrency;
    await _prefs.setString('currency', newCurrency);
  }
}
