import '../services/api_service.dart';
import '../storage/token_storage.dart';

class AuthController {
  // Initialize ApiService internally
  final ApiService api = ApiService();

  Future<String> login(String email, String password) async {
    try {
      final data = await api.login(email, password);
      if (data.containsKey('token')) {
        String token = data['token'];

        // ✅ SAVE TOKEN
        await TokenStorage.saveToken(token);
      } else {
        throw "Token not found in response";
      }

      if (data.containsKey('token')) {
        return data['token'];
      } else {
        throw "Token not found in response";
      }
    } catch (e) {
      throw "Login Failed: $e";
    }
  }
}
