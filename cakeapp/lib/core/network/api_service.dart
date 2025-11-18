import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService([Dio? dio]) : _dio = dio ?? Dio() {
    _dio.options
      ..baseUrl = "https://www.themealdb.com/api/json/v1/1/"
      ..connectTimeout = const Duration(seconds: 10)
      ..receiveTimeout = const Duration(seconds: 10);
  }

  Future<Map<String, dynamic>> get({required String endpoint}) async {
    try {
      final response = await _dio.get(endpoint);
      return response.data;
    } on DioException catch (e) {
      throw Exception("API Error: ${e.message}");
    }
  }

  Future post({required body, required String contentType, required String url, required token, required Map<String, String> headers}) async {}
}
