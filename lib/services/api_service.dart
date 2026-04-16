import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService()
    : _dio = Dio(
        BaseOptions(
          baseUrl: "https://curatorial-adenophyllous-kamari.ngrok-free.dev",
          headers: {"Content-Type": "application/json"},
        ),
      );

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        "/auth/login",
        data: {"name": email, "password": password},
      );
      print("data $response");
      return response.data;
    } catch (e) {
      print("error $e");
      throw "API login failed: $e";
    }
  }
}
