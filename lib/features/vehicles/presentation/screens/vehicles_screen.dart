import 'package:flutter/material.dart';
import 'package:drb_logistics_task/features/vehicles/viewmodel/vehicle_viewmodel.dart';
import 'package:drb_logistics_task/features/vehicles/presentation/widgets/vehicle_card.dart';
import 'package:provider/provider.dart';

class VehiclesScreen extends StatelessWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicleVM = Provider.of<VehicleViewModel>(context);

    return Scaffold(
      //appBar: AppBar(title: const Text("Vehicles")),
      body: ListView.builder(
        itemCount: vehicleVM.vehicles.length,
        itemBuilder: (context, index) {
          final vehicle = vehicleVM.vehicles[index];
          return VehicleCard(vehicle: vehicle);
        },
      ),
    );
  }
}

