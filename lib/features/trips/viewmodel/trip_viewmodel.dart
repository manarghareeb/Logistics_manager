import 'package:flutter/foundation.dart';
import '../data/trip_model.dart';
import '../data/mock_trips.dart';

class TripViewModel extends ChangeNotifier {
  final MockTrips data = MockTrips();

  List<TripModel> get trips => data.trips;

  TripModel? getById(String id) {
    try {
      return data.trips.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  void updateStatus(String id, String newStatus) {
    final trip = getById(id);
    if (trip != null) {
      trip.status = newStatus;
      notifyListeners();
    }
  }

  void addTrip(TripModel trip) {
    data.trips.add(trip);
    notifyListeners();
  }
}

