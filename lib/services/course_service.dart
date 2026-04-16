import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../storage/token_storage.dart';

class CourseController extends GetxController {
  var data = [].obs;
  var isLoading = false.obs;
  var supabaseData = [].obs;

  var isSupabaseLoading = false.obs;

  final Dio dio = Dio();

  Future<void> getFromSupabase() async {
    try {
      isSupabaseLoading.value = true;

      final supabase = Supabase.instance.client;
      final response = await supabase.from('course').select();

      supabaseData.value = response;

      print("Supabase Data: $response");
    } catch (err) {
      print("Supabase error: $err");
    } finally {
      isSupabaseLoading.value = false;
    }
  }

  Future<void> getCourses() async {
    try {
      isLoading.value = true;

      String? token = await TokenStorage.getToken();

      final response = await dio.get(
        "https://curatorial-adenophyllous-kamari.ngrok-free.dev/courses?page=0&size=10",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      data.value = response.data['content'];
    } catch (err) {
      if (err is DioException) {
        print(err.response?.data);
      } else {
        print(err);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
