import 'smart_upload_model.dart';

class SmartUploadsListResponseModel {
  final List<SmartUploadModel> uploads;
  final bool success;

  const SmartUploadsListResponseModel({
    required this.uploads,
    required this.success,
  });

  factory SmartUploadsListResponseModel.fromJson(Map<String, dynamic> json) {
    return SmartUploadsListResponseModel(
      uploads: (json['data'] as List?)
          ?.map((e) => SmartUploadModel.fromJson(e))
          .toList() ?? [],
      success: true, // API doesn't seem to return 'success' flag for GET list, assumption based on typical flow/other models
    );
  }
}
