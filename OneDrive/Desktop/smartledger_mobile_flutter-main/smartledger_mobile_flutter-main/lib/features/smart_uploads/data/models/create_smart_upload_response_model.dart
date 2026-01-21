class CreateSmartUploadResponseModel {
  final String? message;
  final String? status;
  final bool success;

  const CreateSmartUploadResponseModel({
    this.message,
    this.status,
    required this.success,
  });

  factory CreateSmartUploadResponseModel.fromJson(Map<String, dynamic> json) {
    return CreateSmartUploadResponseModel(
      message: json['message'],
      status: json['status'],
      success: json['success'] ?? false,
    );
  }
}
