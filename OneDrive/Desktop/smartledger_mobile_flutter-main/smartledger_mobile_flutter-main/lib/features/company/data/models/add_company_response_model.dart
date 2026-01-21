/// Model for Add Company Response
/// API: POST /companies
class AddCompanyResponseModel {
  final bool success;
  final String message;
  final String? companyId;

  const AddCompanyResponseModel({
    required this.success,
    required this.message,
    this.companyId,
  });

  factory AddCompanyResponseModel.fromJson(Map<String, dynamic> json) {
    return AddCompanyResponseModel(
      success: json['success'] ?? true,
      message: json['message'] ?? 'Company added successfully',
      companyId: json['company_id']?.toString() ?? json['id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      if (companyId != null) 'company_id': companyId,
    };
  }
}
