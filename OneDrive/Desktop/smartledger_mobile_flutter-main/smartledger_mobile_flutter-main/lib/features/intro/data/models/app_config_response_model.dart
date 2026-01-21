/// Model for App Config Response
/// API: GET /app/config
/// Used for: Version check, maintenance mode, feature flags, etc.
class AppConfigResponseModel {
  final String appVersion;
  final String minSupportedVersion;
  final bool maintenanceMode;
  final String? maintenanceMessage;
  final Map<String, bool> featureFlags;

  const AppConfigResponseModel({
    required this.appVersion,
    required this.minSupportedVersion,
    required this.maintenanceMode,
    this.maintenanceMessage,
    required this.featureFlags,
  });

  factory AppConfigResponseModel.fromJson(Map<String, dynamic> json) {
    return AppConfigResponseModel(
      appVersion: json['app_version'] ?? '1.0.0',
      minSupportedVersion: json['min_supported_version'] ?? '1.0.0',
      maintenanceMode: json['maintenance_mode'] ?? false,
      maintenanceMessage: json['maintenance_message'],
      featureFlags: Map<String, bool>.from(json['feature_flags'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'app_version': appVersion,
      'min_supported_version': minSupportedVersion,
      'maintenance_mode': maintenanceMode,
      if (maintenanceMessage != null) 'maintenance_message': maintenanceMessage,
      'feature_flags': featureFlags,
    };
  }

  bool get needsUpdate {
    // Simple version comparison (you can make this more robust)
    return _compareVersions(appVersion, minSupportedVersion) < 0;
  }

  int _compareVersions(String v1, String v2) {
    final v1Parts = v1.split('.').map(int.parse).toList();
    final v2Parts = v2.split('.').map(int.parse).toList();
    
    for (int i = 0; i < 3; i++) {
      if (v1Parts[i] < v2Parts[i]) return -1;
      if (v1Parts[i] > v2Parts[i]) return 1;
    }
    return 0;
  }
}
