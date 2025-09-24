import 'package:drb_logistics_task/features/drivers/viewmodel/driver_viewmodel.dart';
import 'package:drb_logistics_task/features/trips/presentation/screens/assign_trip_screen.dart';
import 'package:drb_logistics_task/features/trips/viewmodel/trip_viewmodel.dart';
import 'package:drb_logistics_task/features/trips/presentation/widgets/trip_card.dart';
import 'package:drb_logistics_task/features/vehicles/viewmodel/vehicle_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tripVM = Provider.of<TripViewModel>(context);
    final driverVM = Provider.of<DriverViewModel>(context, listen: false);
    final vehicleVM = Provider.of<VehicleViewModel>(context, listen: false);

    return Scaffold(
      //appBar: AppBar(title: const Text("Trips")),
      body: ListView.builder(
        itemCount: tripVM.trips.length,
        itemBuilder: (context, index) {
          final trip = tripVM.trips[index];
          return TripCard(trip: trip);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AssignTripScreen(
                drivers: driverVM.getAvailableDrivers(),
                vehicles: vehicleVM.getAvailableVehicles(),
                onTripAssigned: (newTrip) {
                  tripVM.addTrip(newTrip);
                },
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
