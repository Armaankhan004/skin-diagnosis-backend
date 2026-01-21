class AuthResponseModel {
  final String? email;
  final String accessToken;

  const AuthResponseModel({
    this.email,
    required this.accessToken,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    // Handle nested data structure if necessary
    String? token = json['access_token'];
    if (token == null && json['data'] != null) {
      if (json['data'] is Map) {
         token = json['data']['access_token'];
      }
    }
    
    return AuthResponseModel(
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
