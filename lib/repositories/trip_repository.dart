import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/trip_model.dart';
import 'base_repository.dart';

class TripRepository extends BaseRepository {
  /// Lấy danh sách chuyến đi theo trạng thái
  Future<List<Trip>> getTrips({String? status}) async {
    try {
      final queryParams = status != null ? '?status=$status' : '';
      final response = await http.get(
        Uri.parse('${BaseRepository.baseUrl}/trips$queryParams'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        if (body['success'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => Trip.fromJson(json)).toList();
        }
      }
      return [];
    } catch (e) {
      handleError(e, 'TripRepository.getTrips');
      return [];
    }
  }

  /// Lấy chi tiết chuyến đi
  Future<Trip?> getTripById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('${BaseRepository.baseUrl}/trips/$id'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return Trip.fromJson(body['data']);
      }
      return null;
    } catch (e) {
      handleError(e, 'TripRepository.getTripById');
      return null;
    }
  }

  /// Thích/Bỏ thích chuyến đi
  Future<bool> toggleLikeTrip(int id) async {
    try {
      final response = await http.post(
        Uri.parse('${BaseRepository.baseUrl}/trips/$id/like'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 10));
      
      return response.statusCode == 200;
    } catch (e) {
      handleError(e, 'TripRepository.toggleLikeTrip');
      return false;
    }
  }

  /// Thanh toán (Mock)
  Future<bool> checkout(String tripId, Map<String, dynamic> cardInfo) async {
    try {
      final response = await http.post(
        Uri.parse('${BaseRepository.baseUrl}/payments/checkout'),
        headers: await getHeaders(),
        body: jsonEncode({'tripId': tripId, 'cardInfo': cardInfo}),
      ).timeout(const Duration(seconds: 20));

      return response.statusCode == 200;
    } catch (e) {
      handleError(e, 'TripRepository.checkout');
      return false;
    }
  }
}
