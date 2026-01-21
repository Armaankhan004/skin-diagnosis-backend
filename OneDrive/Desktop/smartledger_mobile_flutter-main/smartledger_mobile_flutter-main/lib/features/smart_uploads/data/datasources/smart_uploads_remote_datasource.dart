import 'package:dio/dio.dart';
import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/smart_uploads_list_response_model.dart';
import '../models/presigned_url_response_model.dart';
import '../models/create_smart_upload_response_model.dart';
import '../models/retry_parsing_response_model.dart';
import 'dart:io';

abstract class SmartUploadsRemoteDataSource {
  Future<SmartUploadsListResponseModel> getSmartUploads();
  Future<CreateSmartUploadResponseModel> createSmartUpload(File file, String name);
  Future<RetryParsingResponseModel> retryParsing(int id);
}

class SmartUploadsRemoteDataSourceImpl implements SmartUploadsRemoteDataSource {
  final DioClient dioClient;

  SmartUploadsRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<SmartUploadsListResponseModel> getSmartUploads() async {
    try {
      final response = await dioClient.dio.get('/smart_uploads');
      return SmartUploadsListResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    }
  }

  @override
  Future<CreateSmartUploadResponseModel> createSmartUpload(File file, String name) async {
    try {
      // 1. Get Presigned URL
      // We need to generate a key. Usually helpful to keep extension.
      String fileName = file.path.split('/').last;
      String key = 'smart_uploads/${DateTime.now().millisecondsSinceEpoch}_$fileName'; // Clean key generation

      final presignedResponse = await dioClient.dio.get(
        '/smart_uploads/presigned_url',
        queryParameters: {'key': key},
      );
      final presignedData = PresignedUrlResponseModel.fromJson(presignedResponse.data);

      if (!presignedData.success) {
        throw ServerException("Failed to get upload URL");
      }

      // 2. Upload to S3 (Directly using Dio, bypassing base URL)
      // We use a new Dio instance or avoid interceptors that add Auth headers to AWS!
      // AWS S3 will reject if we send our App's Bearer token.
      final s3Dio = Dio(); 
      
      final formDataMap = Map<String, dynamic>.from(presignedData.urlFields);
      formDataMap['file'] = await MultipartFile.fromFile(file.path, filename: fileName);

      final formData = FormData.fromMap(formDataMap);

      await s3Dio.post(
        presignedData.url,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          validateStatus: (status) => status != null && status < 300, // Accept 200-299
        ),
      );

      // 3. Confirm creation to Backend
      final createResponse = await dioClient.dio.post(
        '/smart_uploads',
        data: {
          "smart_uploads": [
            {
              "name": name,
              "file_path": key, // The key we generated and used
            }
          ]
        },
      );
      return CreateSmartUploadResponseModel.fromJson(createResponse.data);

    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    } catch (e) {
       throw ServerException(e.toString());
    }
  }

  @override
  Future<RetryParsingResponseModel> retryParsing(int id) async {
     try {
      final response = await dioClient.dio.post('/smart_uploads/$id/retry_parsing');
      return RetryParsingResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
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
