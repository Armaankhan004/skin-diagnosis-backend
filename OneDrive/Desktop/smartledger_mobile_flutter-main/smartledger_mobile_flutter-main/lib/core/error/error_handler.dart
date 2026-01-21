import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failures.dart';

class ErrorHandler {
  static Failure handleError(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is ServerException) {
      return ServerFailure(error.message);
    } else if (error is CacheException) {
      return CacheFailure(error.message);
    } else {
      return ServerFailure('An unexpected error occurred: ${error.toString()}');
    }
  }
  
  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerFailure('Connection timeout. Please try again.');
        
      case DioExceptionType.badResponse:
        return _handleResponseError(error.response);
        
      case DioExceptionType.cancel:
        return const ServerFailure('Request cancelled');
        
      case DioExceptionType.connectionError:
        return const ServerFailure('No internet connection');
        
      default:
        return ServerFailure('Network error: ${error.message}');
    }
  }
  
  static Failure _handleResponseError(Response? response) {
    if (response == null) {
      return const ServerFailure('No response from server');
    }
    
    switch (response.statusCode) {
      case 400:
        return ServerFailure(response.data['message'] ?? 'Bad request');
      case 401:
        return const ServerFailure('Unauthorized. Please login again.');
      case 403:
        return const ServerFailure('Access forbidden');
      case 404:
        return const ServerFailure('Resource not found');
      case 500:
        return const ServerFailure('Internal server error');
      default:
        return ServerFailure('Server error: ${response.statusCode}');
    }
  }
  
  static String getErrorMessage(Failure failure) {
    return failure.message;
  }
}
