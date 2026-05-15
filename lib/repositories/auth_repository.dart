import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'base_repository.dart';

class AuthRepository extends BaseRepository {
  /// Đăng nhập bằng Email
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${BaseRepository.baseUrl}/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      ).timeout(const Duration(seconds: 10));

      final Map<String, dynamic> body = jsonDecode(response.body);
      if (response.statusCode == 200 && body['success'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', body['data']['token']);
      }
      return body;
    } catch (e) {
      handleError(e, 'AuthRepository.login');
      return {'success': false, 'message': 'Không thể kết nối đến máy chủ'};
    }
  }

  /// Đăng ký tài khoản mới
  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String country,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${BaseRepository.baseUrl}/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'firstName': firstName,
          'lastName': lastName,
          'country': country,
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 10));

      return jsonDecode(response.body);
    } catch (e) {
      handleError(e, 'AuthRepository.register');
      return {'success': false, 'message': 'Lỗi kết nối khi đăng ký'};
    }
  }

  /// Quên mật khẩu
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('${BaseRepository.baseUrl}/auth/forgot-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      ).timeout(const Duration(seconds: 10));

      return jsonDecode(response.body);
    } catch (e) {
      handleError(e, 'AuthRepository.forgotPassword');
      return {'success': false, 'message': 'Lỗi khi gửi yêu cầu quên mật khẩu'};
    }
  }
}
