class PresignedUrlResponseModel {
  final String url;
  final Map<String, dynamic> urlFields;
  final bool success;

  const PresignedUrlResponseModel({
    required this.url,
    required this.urlFields,
    required this.success,
  });

  factory PresignedUrlResponseModel.fromJson(Map<String, dynamic> json) {
    return PresignedUrlResponseModel(
      url: json['url'] ?? '',
      urlFields: json['url_fields'] ?? {},
      success: json['success'] ?? false,
    );
  }
}
