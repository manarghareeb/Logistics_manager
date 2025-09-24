import 'package:flutter/material.dart';
import '../../../drivers/data/driver_model.dart';
import '../../../vehicles/data/vehicle_model.dart';
import '../../data/trip_model.dart';

class AssignTripScreen extends StatefulWidget {
  final List<DriverModel> drivers;
  final List<VehicleModel> vehicles;
  final Function(TripModel) onTripAssigned;

  const AssignTripScreen({
    super.key,
    required this.drivers,
    required this.vehicles,
    required this.onTripAssigned,
  });

  @override
  State<AssignTripScreen> createState() => _AssignTripScreenState();
}

class _AssignTripScreenState extends State<AssignTripScreen> {
  DriverModel? selectedDriver;
  VehicleModel? selectedVehicle;
  final pickupController = TextEditingController();
  final dropoffController = TextEditingController();

  void _assignTrip() {
    if (selectedDriver != null &&
        selectedVehicle != null &&
        pickupController.text.isNotEmpty &&
        dropoffController.text.isNotEmpty) {
      final newTrip = TripModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        driverId: selectedDriver!.id,
        vehicleId: selectedVehicle!.id,
        pickup: pickupController.text,
        dropoff: dropoffController.text,
        status: "Pending",
      );

      selectedDriver!.status = "On Trip";
      selectedVehicle!.status = "Assigned";

      widget.onTripAssigned(newTrip);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Assign New Trip")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              DropdownButtonFormField<DriverModel>(
                decoration: const InputDecoration(labelText: "Select Driver"),
                items:
                    widget.drivers
                        .where((d) => d.status == "Available")
                        .map(
                          (driver) => DropdownMenuItem(
                            value: driver,
                            child: Text(driver.name),
                          ),
                        )
                        .toList(),
                onChanged: (value) => setState(() => selectedDriver = value),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<VehicleModel>(
                decoration: const InputDecoration(labelText: "Select Vehicle"),
                items:
                    widget.vehicles
                        .where((v) => v.status == "Available")
                        .map(
                          (vehicle) => DropdownMenuItem(
                            value: vehicle,
                            child: Text(vehicle.name),
                          ),
                        )
                        .toList(),
                onChanged: (value) => setState(() => selectedVehicle = value),
              ),
              const SizedBox(height: 12),
              
              TextField(
                controller: pickupController,
                decoration: const InputDecoration(labelText: "Pickup Location"),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dropoffController,
                decoration: const InputDecoration(labelText: "Drop-off Location"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _assignTrip,
                child: const Text("Assign Trip"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
