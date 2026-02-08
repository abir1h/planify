import '../../../../core/services/api_service.dart';
import '../models/login_response_model.dart';

class AuthRepository {
  final Server _server;

  AuthRepository(this._server);

  Future<LoginResponseModel> login(String email, String password) async {
    try {
      final response = await _server.postRequestWithFormData(
        url: 'login',
        formData: {
          'email': email,
          'password': password,
        },
      );

      if (response.status && response.data != null) {
        // ServerResponse.data contains the API response data field
        // We need to reconstruct the full response for LoginResponseModel
        final responseData = response.data as Map<String, dynamic>;
        return LoginResponseModel.fromJson({
          'status': response.status,
          'message': response.message,
          'data': responseData,
        });
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<void> logout() async {
    // Session will be cleared by App.currentSession.clear()
    // This is handled in the auth provider
  }
}
