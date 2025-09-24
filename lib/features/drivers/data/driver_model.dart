class DriverModel {
  final String id;
  final String name;
  final String licenseNumber;
  String status; 
  String? vehicleId; 
  String? tripId; 

  DriverModel({
    required this.id,
    required this.name,
    required this.licenseNumber,
    this.status = "Available",
    this.vehicleId,
    this.tripId,
  });
}
