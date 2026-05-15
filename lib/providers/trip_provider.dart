import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import '../repositories/trip_repository.dart';

class TripProvider with ChangeNotifier {
  final TripRepository _tripRepository = TripRepository();

  List<Trip> _trips = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Trip> get trips => _trips;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Fetch trips with loading state
  Future<void> fetchTrips({String? status}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _trips = await _tripRepository.getTrips(status: status);
      if (_trips.isEmpty && status == null) {
         // Có thể xử lý trường hợp không có dữ liệu
      }
    } catch (e) {
      _errorMessage = "Không thể tải danh sách chuyến đi. Vui lòng thử lại!";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Toggle Like with instant UI update (Optimistic UI - Optional)
  Future<void> toggleLike(int tripId) async {
    final success = await _tripRepository.toggleLikeTrip(tripId);
    if (success) {
      // Re-fetch or update local state
      notifyListeners();
    }
  }
}
