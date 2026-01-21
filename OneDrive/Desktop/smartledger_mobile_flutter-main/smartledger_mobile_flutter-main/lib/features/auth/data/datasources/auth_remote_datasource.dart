import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../models/sign_in_otp_request_model.dart';
import '../models/sign_in_response_model.dart';
import '../models/sign_out_response_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class AuthRemoteDataSource {
  Future<SignInOtpRequestModel> requestOtp(String email);
  Future<SignInResponseModel> verifyOtp(String email, String otp);
  Future<SignOutResponseModel> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<SignInOtpRequestModel> requestOtp(String email) async {
    print('AuthRemoteDataSource: Requesting OTP for $email');
    try {
      final response = await dioClient.dio.post('/sign_in_otp_code', data: {'email': email});
      print('AuthRemoteDataSource: Success response: ${response.statusCode} - ${response.data}');
      return SignInOtpRequestModel.fromJson(response.data);
    } on DioException catch (e) {
       print('AuthRemoteDataSource: DioException: ${e.response?.statusCode} - ${e.response?.data}');
       throw ServerException(_handleDioError(e));
    } catch (e) {
      print('AuthRemoteDataSource: Unknown Exception: $e');
      throw ServerException(e.toString());
    }
  }

  @override
  Future<SignInResponseModel> verifyOtp(String email, String otp) async {
    try {
      final response = await dioClient.dio.post('/sign_in', data: {
        'email': email,
        'otp_code': otp,
      });

      return SignInResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<SignOutResponseModel> signOut() async {
    try {
      final response = await dioClient.dio.post('/sign_out');
      return SignOutResponseModel.fromJson(response.data ?? {'success': true});
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String _handleDioError(DioException error) {
    if (error.error is NetworkException) {
      return (error.error as NetworkException).message;
    }
    if (error.response != null && error.response?.data != null) {
      final data = error.response?.data;
      if (data is Map<String, dynamic>) {
        if (data.containsKey('message')) return data['message'].toString();
        if (data.containsKey('error')) return data['error'].toString();
      } else if (data is String) {
        return data; // Sometimes API returns plain text error
      }
    }
    return error.message ?? 'Unknown Server Error';
  }
}
