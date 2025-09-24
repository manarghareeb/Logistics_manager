import 'package:drb_logistics_task/features/drivers/data/driver_model.dart';
import 'package:drb_logistics_task/features/trips/data/trip_model.dart';
import 'package:drb_logistics_task/features/vehicles/data/vehicle_model.dart';
import 'package:flutter/material.dart';

class VehicleDetailsScreen extends StatelessWidget {
  final VehicleModel vehicle;
  final DriverModel? assignedDriver;
  final TripModel? currentTrip;

  const VehicleDetailsScreen({
    Key? key,
    required this.vehicle,
    this.assignedDriver,
    this.currentTrip,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Vehicle Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              vehicle.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Type: ${vehicle.type}"),
            Text("Status: ${vehicle.status}"),
            const SizedBox(height: 16),

            // Assigned Driver
            Text(
              "Assigned Driver:",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              assignedDriver != null
                  ? assignedDriver!.name
                  : "No driver assigned",
            ),
            const SizedBox(height: 16),

            // Current Trip
            Text(
              "Current Trip:",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              currentTrip != null
                  ? "Trip ID: ${currentTrip!.id} (${currentTrip!.pickup} → ${currentTrip!.dropoff})"
                  : "No trip assigned",
            ),
          ],
        ),
      ),
    );
  }
}

