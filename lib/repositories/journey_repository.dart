import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/journey_model.dart';
import 'base_repository.dart';

class JourneyRepository extends BaseRepository {
  /// Lấy danh sách hành trình
  Future<List<Journey>> getMyJourneys() async {
    try {
      final response = await http.get(
        Uri.parse('${BaseRepository.baseUrl}/journeys'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.map((json) => Journey.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      handleError(e, 'JourneyRepository.getMyJourneys');
      return [];
    }
  }

  /// Tạo hành trình mới
  Future<bool> createJourney(Journey journey) async {
    try {
      final response = await http.post(
        Uri.parse('${BaseRepository.baseUrl}/journeys'),
        headers: await getHeaders(),
        body: jsonEncode(journey.toJson()),
      ).timeout(const Duration(seconds: 10));
      return response.statusCode == 200;
    } catch (e) {
      handleError(e, 'JourneyRepository.createJourney');
      return false;
    }
  }

  /// Xóa hành trình
  Future<bool> deleteJourney(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('${BaseRepository.baseUrl}/journeys/$id'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 10));
      return response.statusCode == 200;
    } catch (e) {
      handleError(e, 'JourneyRepository.deleteJourney');
      return false;
    }
  }
}
