import 'package:dio/dio.dart';
import '../../core/storage/token_storage.dart';

class DioClient {
  final TokenStorage _tokenStorage;
  final String _baseUrl;
  late final Dio _dio;
  
  // Callback for handling 401 Unauthorized errors
  final void Function()? onUnauthorized;

  DioClient({
    required TokenStorage tokenStorage,
    String baseUrl = 'https://be.smartledger.ai/api/v1',
    this.onUnauthorized,
  }) : _tokenStorage = tokenStorage,
       _baseUrl = baseUrl {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _setupInterceptors();
  }

  Dio get dio => _dio;

  void _setupInterceptors() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _tokenStorage.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          // Check if this is a login/auth related request. 
          // If the API returns 401 for "User not found" during login, we should NOT trigger global logout.
          final path = e.requestOptions.path;
          if (!path.contains('/sign_in') && !path.contains('/sign_in_otp_code')) {
             await _tokenStorage.clearToken();
             onUnauthorized?.call();
          }
        }
        return handler.next(e);
      },
    ));
  }
}
