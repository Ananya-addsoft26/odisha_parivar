import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/secure_storage_service.dart';

/// Global controller managing application theme mode and English/Odia/Hindi locales.
class ThemeController extends GetxController {
  ThemeController({SecureStorageService? storageService})
      : _storageOverride = storageService;

  final SecureStorageService? _storageOverride;
  SecureStorageService? get _storage =>
      _storageOverride ??
      (Get.isRegistered<SecureStorageService>()
          ? Get.find<SecureStorageService>()
          : null);

  static const Locale enLocale = Locale('en', 'US');
  static const Locale orLocale = Locale('or', 'IN');
  static const Locale hiLocale = Locale('hi', 'IN');

  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;
  final Rx<Locale> currentLocale = enLocale.obs;

  bool get isDarkMode => themeMode.value == ThemeMode.dark;
  String get currentLanguageCode => currentLocale.value.languageCode;
  bool get isEnglish => currentLanguageCode == 'en';
  bool get isOdia => currentLanguageCode == 'or';
  bool get isHindi => currentLanguageCode == 'hi';

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final code = await _storage?.read(SecureStorageService.keyLanguageCode);
    if (code != null && code.isNotEmpty) {
      await setLocaleByCode(code, persist: false);
    }
  }

  void toggleTheme() {
    themeMode.value = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    Get.changeThemeMode(themeMode.value);
  }

  /// Switches the active application locale among English ('en'), Odia ('or'), and Hindi ('hi').
  Future<void> setLocaleByCode(
    String languageCode, {
    bool persist = true,
  }) async {
    final Locale nextLocale;
    switch (languageCode) {
      case 'or':
        nextLocale = orLocale;
      case 'hi':
        nextLocale = hiLocale;
      default:
        nextLocale = enLocale;
    }

    currentLocale.value = nextLocale;
    Get.updateLocale(nextLocale);

    if (persist) {
      await _storage?.write(
        SecureStorageService.keyLanguageCode,
        nextLocale.languageCode,
      );
    }
  }

  /// Cycles through English -> Odia -> Hindi.
  Future<void> toggleLanguage() async {
    if (isEnglish) {
      await setLocaleByCode('or');
    } else if (isOdia) {
      await setLocaleByCode('hi');
    } else {
      await setLocaleByCode('en');
    }
  }
}
