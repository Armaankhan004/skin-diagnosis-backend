class SmartUploadModel {
  final int id;
  final String? name;
  final String? slug;
  final String? uploadType;
  final String? status;
  final String? filePath;
  final String? addedAt;
  final String? vendor;
  final String? reviewStatus;
  final String? parserStatus;
  final String? parserStatusMessage;
  final String? parsingTime;
  final String? createdAt;

  const SmartUploadModel({
    required this.id,
    this.name,
    this.slug,
    this.uploadType,
    this.status,
    this.filePath,
    this.addedAt,
    this.vendor,
    this.reviewStatus,
    this.parserStatus,
    this.parserStatusMessage,
    this.parsingTime,
    this.createdAt,
  });

  factory SmartUploadModel.fromJson(Map<String, dynamic> json) {
    return SmartUploadModel(
      id: json['id'] ?? 0,
      name: json['name'],
      slug: json['slug'],
      uploadType: json['upload_type'],
      status: json['status'],
      filePath: json['file_path'],
      addedAt: json['added_at'],
      vendor: json['vendor'],
      reviewStatus: json['review_status'],
      parserStatus: json['parser_status'],
      parserStatusMessage: json['parser_status_message'],
      parsingTime: json['parsing_time'],
      createdAt: json['created_at'],
    );
  }
}
