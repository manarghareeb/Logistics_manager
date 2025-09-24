/*import 'package:drb_logistics_task/features/drivers/data/driver_model.dart';

class MockDrivers {
  final List<DriverModel> drivers = [
    DriverModel(id: "d1", name: "Ahmed Ali", licenseNumber: "LIC123"),
    DriverModel(id: "d2", name: "Sara Mohamed", licenseNumber: "LIC456"),
  ];
}
*/
import 'driver_model.dart';

class MockDrivers {
  final List<DriverModel> drivers = [
    DriverModel(
      id: "D1",
      name: "Ali Hassan",
      licenseNumber: "LIC123",
      status: "On Trip",
      vehicleId: "V2",
      tripId: "T1",
    ),
    DriverModel(
      id: "D2",
      name: "Omar Ahmed",
      licenseNumber: "LIC456",
      status: "Available",
    ),
    DriverModel(
      id: "D3",
      name: "Khaled Omar",
      licenseNumber: "LIC789",
      status: "Available",
    ),
  ];
}
