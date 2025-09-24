import 'package:drb_logistics_task/features/drivers/viewmodel/driver_viewmodel.dart';
import 'package:drb_logistics_task/features/trips/data/trip_model.dart';
import 'package:drb_logistics_task/features/vehicles/viewmodel/vehicle_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TripDetailsScreen extends StatefulWidget {
  final TripModel trip;

  const TripDetailsScreen({super.key, required this.trip});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  late String status;

  @override
  void initState() {
    super.initState();
    status = widget.trip.status;
  }

  void _updateStatus(String newStatus) {
    setState(() {
      status = newStatus;
      widget.trip.status = newStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final driverVM = Provider.of<DriverViewModel>(context, listen: false);
    final vehicleVM = Provider.of<VehicleViewModel>(context, listen: false);

    final driver = widget.trip.driverId != null ? driverVM.getById(widget.trip.driverId!) : null;
    final vehicle = widget.trip.vehicleId != null ? vehicleVM.getById(widget.trip.vehicleId!) : null;

    return Scaffold(
      appBar: AppBar(title: Text("Trip ${widget.trip.id} Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pickup: ${widget.trip.pickup}", style: const TextStyle(fontSize: 16)),
            Text("Drop-off: ${widget.trip.dropoff}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Text("Driver: ${driver?.name ?? "Unassigned"}"),
            Text("Vehicle: ${vehicle?.name ?? "Unassigned"}"),
            const SizedBox(height: 12),
            Text("Status: $status",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: status == "Completed"
                        ? Colors.green
                        : status == "In Progress"
                            ? Colors.orange
                            : Colors.blue)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () => _updateStatus("In Progress"),
                  child: const Text("Start Trip"),
                ),
                ElevatedButton(
                  onPressed: () => _updateStatus("Completed"),
                  child: const Text("Complete Trip"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

