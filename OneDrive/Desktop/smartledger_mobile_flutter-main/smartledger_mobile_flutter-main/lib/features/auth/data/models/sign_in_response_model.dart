/// Model for Sign In Response (OTP Verification)
/// API: POST /sign_in
class SignInResponseModel {
  final String? email;
  final String accessToken;

  const SignInResponseModel({
    this.email,
    required this.accessToken,
  });

  factory SignInResponseModel.fromJson(Map<String, dynamic> json) {
    // Handle nested data structure if necessary
    String? token = json['access_token'];
    if (token == null && json['data'] != null) {
      if (json['data'] is Map) {
         token = json['data']['access_token'];
      }
    }
    
    return SignInResponseModel(
      email: json['email'],
      accessToken: token ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'access_token': accessToken,
    };
  }
}
