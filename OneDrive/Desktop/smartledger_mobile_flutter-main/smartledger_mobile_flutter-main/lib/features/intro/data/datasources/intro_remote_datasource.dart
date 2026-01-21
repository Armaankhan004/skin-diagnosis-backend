import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../models/app_config_response_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class IntroRemoteDataSource {
  Future<AppConfigResponseModel> getAppConfig();
}

class IntroRemoteDataSourceImpl implements IntroRemoteDataSource {
  final DioClient dioClient;

  IntroRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<AppConfigResponseModel> getAppConfig() async {
    print('IntroRemoteDataSource: Fetching app config');
    try {
      final response = await dioClient.dio.get('/app/config');
      print('IntroRemoteDataSource: Config fetched successfully');
      return AppConfigResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       print('IntroRemoteDataSource: DioException: ${e.response?.statusCode}');
       throw ServerException(_handleDioError(e));
    } catch (e) {
      print('IntroRemoteDataSource: Unknown Exception: $e');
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
        return data;
      }
    }
    return error.message ?? 'Unknown Server Error';
  }
}
