import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  final _storage = GetStorage();

  // Reactive variables
  var isDarkMode = false.obs;
  var currentLanguage = 'English (US)'.obs;
  var pushNotifications = true.obs;

  @override
  void onInit() {
    super.onInit();
    // Only READ the values in onInit to set the variables, do NOT apply them yet.
    isDarkMode.value = _storage.read('isDarkMode') ?? false;
    
    String? savedLang = _storage.read('language_name');
    if (savedLang != null) {
      currentLanguage.value = savedLang;
    }
    
    pushNotifications.value = _storage.read('notifications') ?? true;
  }

  @override
  void onReady() {
    super.onReady();
    // APPLY the theme and language here, AFTER the UI has finished its first build.
    _applySavedSettings();
  }

  void _applySavedSettings() {
    // 1. Apply Dark Mode if it was saved
    bool? savedTheme = _storage.read('isDarkMode');
    if (savedTheme != null) {
      Get.changeThemeMode(savedTheme ? ThemeMode.dark : ThemeMode.light);
    }

    // 2. Apply Language if it was saved
    String? savedCode = _storage.read('language_code');
    if (savedCode != null) {
      var locale = savedCode == 'km' ? const Locale('km', 'KH') : const Locale('en', 'US');
      Get.updateLocale(locale);
    }
  }

  // Toggle Day/Night Mode
  void toggleTheme(bool isDark) {
    isDarkMode.value = isDark;
    _storage.write('isDarkMode', isDark);
    Get.changeThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  // Change Language
  void changeLanguage(String langCode, String langName) {
    currentLanguage.value = langName;
    
    // Save both the name (for UI) and the code (for logic)
    _storage.write('language_name', langName);
    _storage.write('language_code', langCode);

    var locale = langCode == 'km' ? const Locale('km', 'KH') : const Locale('en', 'US');
    Get.updateLocale(locale);

    Get.back(); // Close bottom sheet
  }

  void toggleNotifications(bool val) {
    pushNotifications.value = val;
    _storage.write('notifications', val);
  }
}