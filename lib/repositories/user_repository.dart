import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'base_repository.dart';

class UserRepository extends BaseRepository {
  /// Lấy thông tin cá nhân
  Future<Map<String, dynamic>?> getProfile() async {
    try {
      final response = await http.get(
        Uri.parse('${BaseRepository.baseUrl}/users/profile'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body)['data'];
      }
      return null;
    } catch (e) {
      handleError(e, 'UserRepository.getProfile');
      return null;
    }
  }

  /// Cập nhật thông tin cá nhân
  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await http.put(
        Uri.parse('${BaseRepository.baseUrl}/users/profile'),
        headers: await getHeaders(),
        body: jsonEncode(data),
      ).timeout(const Duration(seconds: 10));
      return response.statusCode == 200;
    } catch (e) {
      handleError(e, 'UserRepository.updateProfile');
      return false;
    }
  }

  /// Lấy tất cả ảnh từ các hành trình
  Future<List<String>> getMyPhotos() async {
    try {
      final response = await http.get(
        Uri.parse('${BaseRepository.baseUrl}/media/photos'),
        headers: await getHeaders(),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.cast<String>();
      }
      return [];
    } catch (e) {
      handleError(e, 'UserRepository.getMyPhotos');
      return [];
    }
  }

  /// Upload Photo (Multipart Request)
  Future<String?> uploadPhoto(XFile imageFile) async {
    try {
      final request = http.MultipartRequest(
        'POST', 
        Uri.parse('${BaseRepository.baseUrl}/media/upload')
      );
      
      final headers = await getHeaders();
      request.headers.addAll(headers);

      final bytes = await imageFile.readAsBytes();
      final multipartFile = http.MultipartFile.fromBytes(
        'photo', 
        bytes,
        filename: imageFile.name,
        contentType: MediaType('image', 'jpeg'),
      );
      
      request.files.add(multipartFile);

      final streamedResponse = await request.send().timeout(const Duration(seconds: 30));
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body['url'];
      }
      return null;
    } catch (e) {
      handleError(e, 'UserRepository.uploadPhoto');
      return null;
    }
  }
}
