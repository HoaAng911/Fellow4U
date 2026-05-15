import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class BaseRepository {
  static const String baseUrl = kIsWeb 
    ? 'http://localhost:3000/api' 
    : 'http://10.0.2.2:3000/api';

  static String get baseStaticUrl => baseUrl.replaceAll('/api', '');

  Future<Map<String, String>> getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Xử lý lỗi tập trung
  void handleError(dynamic e, String source) {
    debugPrint('Error in $source: $e');
    // Có thể throw CustomException ở đây để UI bắt
    throw Exception('Connection error in $source');
  }
}
