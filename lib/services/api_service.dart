import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import '../models/trip_model.dart';
import '../models/journey_model.dart';

class ApiService {
  // Tự động nhận diện môi trường: Web dùng localhost, Android Emulator dùng 10.0.2.2
  static const String baseUrl = kIsWeb 
    ? 'http://localhost:3000/api' 
    : 'http://10.0.2.2:3000/api';

  /// Domain của server để hiển thị ảnh từ folder /uploads
  static String get baseStaticUrl => baseUrl.replaceAll('/api', '');

  /// Helper: Lấy headers kèm Token (JWT)
  static Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Lấy danh sách chuyến đi theo trạng thái (Current, Next, Past, Wishlist)
  static Future<List<Trip>> getTrips({String? status}) async {
    try {
      final queryParams = status != null ? '?status=$status' : '';
      final response = await http.get(Uri.parse('$baseUrl/trips$queryParams'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        if (body['success'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => Trip.fromJson(json)).toList();
        }
      }
      return [];
    } catch (e) {
      print('Error fetching trips: $e');
      return [];
    }
  }

  /// Đăng nhập bằng Email
  static Future<Map<String, dynamic>?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      final Map<String, dynamic> body = jsonDecode(response.body);
      if (response.statusCode == 200 && body['success'] == true) {
        // Lưu Token vào SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', body['data']['token']);
        return body;
      }
      return body; // Trả về body để lấy message lỗi
    } catch (e) {
      print('Error logging in: $e');
      return {'success': false, 'message': 'Connection error'};
    }
  }

  /// Đăng ký tài khoản mới
  static Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String country,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'firstName': firstName,
          'lastName': lastName,
          'country': country,
          'email': email,
          'password': password,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  /// Quên mật khẩu
  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/forgot-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  /// Thanh toán (Mock)
  static Future<bool> checkout(String tripId, Map<String, dynamic> cardInfo) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/payments/checkout'),
        headers: await _getHeaders(),
        body: jsonEncode({'tripId': tripId, 'cardInfo': cardInfo}),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error during checkout: $e');
      return false;
    }
  }

  // ==========================================
  // NEW APIS (Hệ thống đạt 10+ APIs)
  // ==========================================

  /// 6. Lấy chi tiết chuyến đi
  static Future<Trip?> getTripById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/trips/$id'));
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return Trip.fromJson(body['data']);
      }
      return null;
    } catch (e) {
      print('Error fetching trip details: $e');
      return null;
    }
  }

  /// 7. Thích/Bỏ thích chuyến đi
  static Future<bool> toggleLikeTrip(int id) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/trips/$id/like'),
        headers: await _getHeaders(),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// 8. Lấy thông tin cá nhân
  static Future<Map<String, dynamic>?> getProfile() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/profile'),
        headers: await _getHeaders(),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body)['data'];
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// 9. Cập nhật thông tin cá nhân
  static Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/profile'),
        headers: await _getHeaders(),
        body: jsonEncode(data),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// 10. Lấy danh sách hành trình (Journeys)
  static Future<List<Journey>> getMyJourneys() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/journeys'),
        headers: await _getHeaders(),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.map((json) => Journey.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching journeys: $e');
      return [];
    }
  }

  /// 11. Tạo hành trình mới
  static Future<bool> createJourney(Journey journey) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/journeys'),
        headers: await _getHeaders(),
        body: jsonEncode(journey.toJson()),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error creating journey: $e');
      return false;
    }
  }

  /// 13. Xóa hành trình
  static Future<bool> deleteJourney(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/journeys/$id'),
        headers: await _getHeaders(),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// 14. Lấy tất cả ảnh từ các hành trình
  static Future<List<String>> getMyPhotos() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/media/photos'),
        headers: await _getHeaders(),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.cast<String>();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// 12. Upload Photo (Multipart Request) - Hỗ trợ Web & Mobile
  static Future<String?> uploadPhoto(XFile imageFile) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/media/upload'));
      
      // Thêm Token vào Header cho Multipart
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // Đọc ảnh dưới dạng Bytes (Để chạy được cả trên Web)
      final bytes = await imageFile.readAsBytes();
      final multipartFile = http.MultipartFile.fromBytes(
        'photo', 
        bytes,
        filename: imageFile.name,
        contentType: MediaType('image', 'jpeg'),
      );
      
      request.files.add(multipartFile);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body['url']; // Trả về URL của ảnh đã upload
      }
      return null;
    } catch (e) {
      print('Error uploading photo: $e');
      return null;
    }
  }
}
