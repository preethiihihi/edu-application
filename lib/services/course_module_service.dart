import 'package:dio/dio.dart';
import '../storage/token_storage.dart';

class CourseModuleService {
  final Dio dio = Dio();

  Future<List<dynamic>> getCourseModules(int courseId) async {
    try {
      String? token = await TokenStorage.getToken();
      print("token ");
      final response = await dio.get(
        "https://curatorial-adenophyllous-kamari.ngrok-free.dev/courses/$courseId/modules",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      print("response ${response.data}");
      return response.data;
    } catch (e) {
      print("response $e");
      throw Exception("Error fetching modules: $e");
    }
  }
}
