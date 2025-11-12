import 'package:dio/dio.dart';
import 'package:fleetoo_lcs/config/environment.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_rest_client.g.dart';

@Riverpod(keepAlive: true)
class DioRestClient extends _$DioRestClient {
  Dio? dio = Dio(
    BaseOptions(
      baseUrl: Environment.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  @override
  Dio? build() {
    dio = Dio(
      BaseOptions(
        baseUrl: Environment.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    return dio;
  }

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio?.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return response?.data;
    } on DioException catch (e) {
      throw Exception('Failed to GET data: ${e.message}');
    }
  }
}
