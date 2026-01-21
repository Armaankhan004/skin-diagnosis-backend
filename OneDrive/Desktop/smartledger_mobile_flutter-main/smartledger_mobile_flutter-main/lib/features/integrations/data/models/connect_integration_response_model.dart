/// Model for Connect Integration Response
/// API: POST /integrations/connect
class ConnectIntegrationResponseModel {
  final bool success;
  final String message;
  final String? integrationId;

  const ConnectIntegrationResponseModel({
    required this.success,
    required this.message,
    this.integrationId,
  });

  factory ConnectIntegrationResponseModel.fromJson(Map<String, dynamic> json) {
    return ConnectIntegrationResponseModel(
      success: json['success'] ?? true,
      message: json['message'] ?? 'Integration connected successfully',
      integrationId: json['integration_id']?.toString(),
    );
  }
}
