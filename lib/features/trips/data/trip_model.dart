class TripModel {
  final String id;
  final String pickup;
  final String dropoff;
  String status; 
  String? driverId;
  String? vehicleId;

  TripModel({
    required this.id,
    required this.pickup,
    required this.dropoff,
    this.status = "Pending",
    this.driverId,
    this.vehicleId,
  });
}
