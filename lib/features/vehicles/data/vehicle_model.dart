class VehicleModel {
  final String id;
  final String name;
  final String type; 
  String status; 
  String? driverId;
  String? tripId;

  VehicleModel({
    required this.id,
    required this.name,
    required this.type,
    this.status = "Available",
    this.driverId,
    this.tripId,
  });
}
