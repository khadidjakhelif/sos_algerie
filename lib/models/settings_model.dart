

class SettingsModel {
  bool isDarkMode;
  String language;
  bool locationEnabled;
  bool cameraEnabled;
  bool microphoneEnabled;
  String appVersion;

  SettingsModel({
    this.isDarkMode = true,
    this.language = 'Français (FR)',
    this.locationEnabled = true,
    this.cameraEnabled = true,
    this.microphoneEnabled = true,
    this.appVersion = 'v1.2.4',
  });

  // Check if all permissions are active
  bool get allPermissionsActive =>
      locationEnabled && cameraEnabled && microphoneEnabled;

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'isDarkMode': isDarkMode,
      'language': language,
      'locationEnabled': locationEnabled,
      'cameraEnabled': cameraEnabled,
      'microphoneEnabled': microphoneEnabled,
    };
  }

  // Create from JSON
  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      isDarkMode: json['isDarkMode'] ?? true,
      language: json['language'] ?? 'Français (FR)',
      locationEnabled: json['locationEnabled'] ?? true,
      cameraEnabled: json['cameraEnabled'] ?? true,
      microphoneEnabled: json['microphoneEnabled'] ?? true,
    );
  }
}