/*import 'package:drb_logistics_task/features/vehicles/data/vehicle_model.dart';

class MockVehicles {
  final List<VehicleModel> vehicles = [
    VehicleModel(id: "v1", name: "Truck 001", type: "Truck"),
    VehicleModel(id: "v2", name: "Van 002", type: "Van"),
    VehicleModel(id: "v3", name: "Bike 003", type: "Bike"),
  ];
}
*/

import 'vehicle_model.dart';

class MockVehicles {
  final List<VehicleModel> vehicles = [
    VehicleModel(
      id: "V1",
      name: "Truck 01",
      type: "Truck",
      status: "Available",
    ),
    VehicleModel(
      id: "V2",
      name: "Van 02",
      type: "Van",
      status: "Assigned",
      driverId: "D1",
      tripId: "T1",
    ),
    VehicleModel(
      id: "V3",
      name: "Bike 03",
      type: "Bike",
      status: "Available",
    ),
  ];
}
