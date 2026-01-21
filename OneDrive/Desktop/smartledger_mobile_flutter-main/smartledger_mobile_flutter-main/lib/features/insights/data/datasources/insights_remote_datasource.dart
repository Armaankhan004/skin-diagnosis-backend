import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../models/insights_list_response_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class InsightsRemoteDataSource {
  Future<InsightsListResponseModel> getInsights(String companyId);
}

class InsightsRemoteDataSourceImpl implements InsightsRemoteDataSource {
  final DioClient dioClient;

  InsightsRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<InsightsListResponseModel> getInsights(String companyId) async {
    try {
      final response = await dioClient.dio.get('/insights',
        queryParameters: {'company_id': companyId});
      return InsightsListResponseModel.fromJson(response.data);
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
        return data;
      }
    }
    return error.message ?? 'Unknown Server Error';
  }
}
