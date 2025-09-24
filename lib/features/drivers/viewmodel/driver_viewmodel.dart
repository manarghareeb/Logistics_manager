import 'package:flutter/foundation.dart';
import '../data/driver_model.dart';
import '../data/mock_drivers.dart';

class DriverViewModel extends ChangeNotifier {
  final MockDrivers data = MockDrivers();

  List<DriverModel> get drivers => data.drivers;

  List<DriverModel> get availableDrivers =>
    data.drivers.where((d) => d.status == "Available").toList();

  DriverModel? getById(String id) {
    try {
      return data.drivers.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }

  void updateStatus(String id, String newStatus) {
    final driver  = getById(id);
    if (driver != null) {
      driver .status = newStatus;
      notifyListeners();
    }
  }

  List<DriverModel> getAvailableDrivers() =>
    data.drivers.where((d) => d.status == "Available").toList();

}
