import 'package:flutter/foundation.dart';
import '../data/vehicle_model.dart';
import '../data/mock_vehicles.dart';

class VehicleViewModel extends ChangeNotifier {
  final MockVehicles data = MockVehicles();

  List<VehicleModel> get vehicles => data.vehicles;

  List<VehicleModel> get availableVehicles =>
    data.vehicles.where((v) => v.status == "Available").toList();

  VehicleModel? getById(String id) {
    try {
      return data.vehicles.firstWhere((v) => v.id == id);
    } catch (_) {
      return null;
    }
  }

  void updateStatus(String id, String newStatus) {
    final vehicle  = getById(id);
    if (vehicle  != null) {
      vehicle .status = newStatus;
      notifyListeners();
    }
  }

  List<VehicleModel> getAvailableVehicles() =>
    data.vehicles.where((v) => v.status == "Available").toList();
}
