import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../models/dashboard_overview_response_model.dart';
import '../models/profitability_response_model.dart';
import '../models/liquidity_response_model.dart';
import '../models/efficiency_response_model.dart';
import '../models/taxation_response_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardOverviewResponseModel> getOverview(String companyId);
  Future<ProfitabilityResponseModel> getProfitability(String companyId);
  Future<LiquidityResponseModel> getLiquidity(String companyId);
  Future<EfficiencyResponseModel> getEfficiency(String companyId);
  Future<TaxationResponseModel> getTaxation(String companyId);
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final DioClient dioClient;

  DashboardRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<DashboardOverviewResponseModel> getOverview(String companyId) async {
    try {
      final response = await dioClient.dio.get('/dashboard/overview', 
        queryParameters: {'company_id': companyId});
      return DashboardOverviewResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProfitabilityResponseModel> getProfitability(String companyId) async {
    try {
      final response = await dioClient.dio.get('/dashboard/profitability',
        queryParameters: {'company_id': companyId});
      return ProfitabilityResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<LiquidityResponseModel> getLiquidity(String companyId) async {
    try {
      final response = await dioClient.dio.get('/dashboard/liquidity',
        queryParameters: {'company_id': companyId});
      return LiquidityResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<EfficiencyResponseModel> getEfficiency(String companyId) async {
    try {
      final response = await dioClient.dio.get('/dashboard/efficiency',
        queryParameters: {'company_id': companyId});
      return EfficiencyResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       throw ServerException(_handleDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<TaxationResponseModel> getTaxation(String companyId) async {
    try {
      final response = await dioClient.dio.get('/dashboard/taxation',
        queryParameters: {'company_id': companyId});
      return TaxationResponseModel.fromJson(response.data);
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
