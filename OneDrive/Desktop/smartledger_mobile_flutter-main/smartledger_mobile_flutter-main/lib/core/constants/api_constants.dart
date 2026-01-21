class ApiConstants {
  static const String baseUrl = 'https://be.smartledger.ai/api/v1';
  
  // Auth endpoints
  static const String signInOtp = '/sign_in_otp_code';
  static const String signIn = '/sign_in';
  static const String signOut = '/sign_out';
  
  // Timeout
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
