import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../models/integrations_list_response_model.dart';
import '../models/connect_integration_response_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class IntegrationsRemoteDataSource {
  Future<IntegrationsListResponseModel> getIntegrations();
  Future<ConnectIntegrationResponseModel> connectIntegration(String integrationType, Map<String, dynamic> credentials);
}

class IntegrationsRemoteDataSourceImpl implements IntegrationsRemoteDataSource {
  final DioClient dioClient;

  IntegrationsRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<IntegrationsListResponseModel> getIntegrations() async {
    try {
      final response = await dioClient.dio.get('/integrations');
      return IntegrationsListResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ConnectIntegrationResponseModel> connectIntegration(
    String integrationType, 
    Map<String, dynamic> credentials
  ) async {
    try {
      final response = await dioClient.dio.post('/integrations/connect', data: {
        'integration_type': integrationType,
        ...credentials,
      });
      return ConnectIntegrationResponseModel.fromJson(response.data);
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
