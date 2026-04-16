import 'package:dio/dio.dart';
import '../storage/token_storage.dart';

class SectionService {
  final Dio _dio = Dio();

  Future<List<dynamic>> getSections(int moduleId) async {
    try {
        String? token = await TokenStorage.getToken();
      final response = await _dio.get(
        "https://curatorial-adenophyllous-kamari.ngrok-free.dev/modules/$moduleId/sections",
        options: Options(
          headers: {
            "Content-Type": "application/json",
             "Authorization": "Bearer $token",
          },
        ),
      );

      return response.data;
    } catch (e) {
      throw Exception("Failed to load sections: $e");
    }
  }
}