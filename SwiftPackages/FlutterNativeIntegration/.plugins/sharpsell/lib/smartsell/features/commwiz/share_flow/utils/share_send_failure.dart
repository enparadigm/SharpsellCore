import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

/// True when the seller lost connectivity (including mid-upload).
bool isShareSendNetworkFailure(Object error) {
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return true;
      case DioExceptionType.unknown:
        return error.response == null;
      case DioExceptionType.badResponse:
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      // Body already arrived; decoding it timed out.
      case DioExceptionType.transformTimeout:
        return false;
    }
  }
  return error is http.ClientException;
}

int? shareSendStatusCode(Object error) {
  if (error is DioException) {
    return error.response?.statusCode;
  }
  return null;
}
