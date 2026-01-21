/// Model for Sign Out Response
/// API: POST /sign_out
class SignOutResponseModel {
  final bool success;
  final String? message;

  const SignOutResponseModel({
    required this.success,
    this.message,
  });

  factory SignOutResponseModel.fromJson(Map<String, dynamic> json) {
    return SignOutResponseModel(
      success: json['success'] ?? true,
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      if (message != null) 'message': message,
    };
  }
}
