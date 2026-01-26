import 'package:flutter/cupertino.dart';

import '../models/settings_model.dart';

class SettingsController extends ChangeNotifier {
  SettingsModel _settings = SettingsModel();

  SettingsModel get settings => _settings;

  // Toggle Dark Mode
  void toggleDarkMode() {
    _settings.isDarkMode = !_settings.isDarkMode;
    notifyListeners();
    _saveSettings();
  }

  // Change Language
  void changeLanguage(String language) {
    _settings.language = language;
    notifyListeners();
    _saveSettings();
  }

  // Toggle Permission
  void togglePermission(String permissionType, bool value) {
    switch (permissionType) {
      case 'location':
        _settings.locationEnabled = value;
        break;
      case 'camera':
        _settings.cameraEnabled = value;
        break;
      case 'microphone':
        _settings.microphoneEnabled = value;
        break;
    }
    notifyListeners();
    _saveSettings();
  }

  // Save settings (implement with shared_preferences or local storage)
  Future<void> _saveSettings() async {
    // TODO: Save to local storage
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('settings', jsonEncode(_settings.toJson()));
  }

  // Load settings
  Future<void> loadSettings() async {
    // TODO: Load from local storage
    // final prefs = await SharedPreferences.getInstance();
    // final settingsJson = prefs.getString('settings');
    // if (settingsJson != null) {
    //   _settings = SettingsModel.fromJson(jsonDecode(settingsJson));
    //   notifyListeners();
    // }
  }

  // Sign Out
  Future<void> signOut() async {
    // TODO: Implement sign out logic
    // Clear user session, navigate to login, etc.
  }
}