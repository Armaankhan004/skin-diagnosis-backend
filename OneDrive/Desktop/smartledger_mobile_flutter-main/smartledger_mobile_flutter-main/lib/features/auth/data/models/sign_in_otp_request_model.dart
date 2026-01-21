/// Model for OTP Request Response
/// API: POST /sign_in_otp_code
class SignInOtpRequestModel {
  final bool success;
  final String message;

  const SignInOtpRequestModel({
    required this.success,
    required this.message,
  });

  factory SignInOtpRequestModel.fromJson(Map<String, dynamic> json) {
    return SignInOtpRequestModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}
