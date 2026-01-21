import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../models/company_list_response_model.dart';
import '../models/add_company_response_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class CompanyRemoteDataSource {
  Future<CompanyListResponseModel> getCompanies();
  Future<AddCompanyResponseModel> addCompany(String companyName, String gstin);
}

class CompanyRemoteDataSourceImpl implements CompanyRemoteDataSource {
  final DioClient dioClient;

  CompanyRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<CompanyListResponseModel> getCompanies() async {
    print('CompanyRemoteDataSource: Fetching companies');
    try {
      final response = await dioClient.dio.get('/companies');
      print('CompanyRemoteDataSource: Success response: ${response.statusCode}');
      return CompanyListResponseModel.fromJson(response.data);
    } on DioException catch (e) {
       print('CompanyRemoteDataSource: DioException: ${e.response?.statusCode}');
       throw ServerException(_handleDioError(e));
    } catch (e) {
      print('CompanyRemoteDataSource: Unknown Exception: $e');
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AddCompanyResponseModel> addCompany(String companyName, String gstin) async {
    print('CompanyRemoteDataSource: Adding company $companyName');
    try {
      final response = await dioClient.dio.post('/companies', data: {
        'company_name': companyName,
        'gstin': gstin,
      });
      print('CompanyRemoteDataSource: Company added successfully');
      return AddCompanyResponseModel.fromJson(response.data);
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
