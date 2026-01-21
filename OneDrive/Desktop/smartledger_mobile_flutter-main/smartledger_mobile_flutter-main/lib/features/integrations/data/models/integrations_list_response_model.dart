/// Model for Integrations List Response
/// API: GET /integrations
class IntegrationsListResponseModel {
  final List<Integration> integrations;

  const IntegrationsListResponseModel({required this.integrations});

  factory IntegrationsListResponseModel.fromJson(Map<String, dynamic> json) {
    final integrationsList = json['integrations'] as List? ?? [];
    return IntegrationsListResponseModel(
      integrations: integrationsList.map((i) => Integration.fromJson(i)).toList(),
    );
  }
}

class Integration {
  final String id;
  final String name;
  final String type;
  final bool isConnected;
  final String? status;

  const Integration({
    required this.id,
    required this.name,
    required this.type,
    required this.isConnected,
    this.status,
  });

  factory Integration.fromJson(Map<String, dynamic> json) {
    return Integration(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      isConnected: json['is_connected'] ?? false,
      status: json['status'],
    );
  }
}
