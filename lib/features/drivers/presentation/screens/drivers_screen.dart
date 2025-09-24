import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/driver_viewmodel.dart';
import '../widgets/driver_card.dart';
import 'driver_details_screen.dart';

class DriversScreen extends StatelessWidget {
  final DriverViewModel viewModel = DriverViewModel();

  DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final driversVM = Provider.of<DriverViewModel>(context);;

    return Scaffold(
      //appBar: AppBar(title: const Text("Drivers")),
      body: ListView.builder(
        itemCount: driversVM.drivers.length,
        itemBuilder: (context, index) {
          return DriverCard(
            driver: driversVM.drivers[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DriverDetailsScreen(driver: driversVM.drivers[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
