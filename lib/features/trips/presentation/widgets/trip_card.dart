import 'package:drb_logistics_task/features/drivers/viewmodel/driver_viewmodel.dart';
import 'package:drb_logistics_task/features/trips/data/trip_model.dart';
import 'package:drb_logistics_task/features/trips/presentation/screens/trip_details_screen.dart';
import 'package:drb_logistics_task/features/vehicles/viewmodel/vehicle_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TripCard extends StatelessWidget {
  final TripModel trip;

  const TripCard({super.key, required this.trip});

  Color _getStatusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.blue;
      case "In Progress":
        return Colors.orange;
      case "Completed":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final driverVM = Provider.of<DriverViewModel>(context, listen: false);
    final vehicleVM = Provider.of<VehicleViewModel>(context, listen: false);

    final driver = trip.driverId != null ? driverVM.getById(trip.driverId!) : null;
    final vehicle = trip.vehicleId != null ? vehicleVM.getById(trip.vehicleId!) : null;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        title: Text("Trip ID: ${trip.id}"),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Driver: ${driver?.name ?? "Unassigned"}"),
            Text("Vehicle: ${vehicle?.name ?? "Unassigned"}"),
            Text("Pickup: ${trip.pickup} → Drop-off: ${trip.dropoff}"),
          ],
        ),
        trailing: Text(
          trip.status,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: _getStatusColor(trip.status),
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TripDetailsScreen(trip: trip),
            ),
          );
        },
      ),
    );
  }
}

