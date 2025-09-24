import 'package:flutter/material.dart';
import '../../data/driver_model.dart';

class DriverDetailsScreen extends StatelessWidget {
  final DriverModel driver;

  const DriverDetailsScreen({super.key, required this.driver});

  Widget buildInfoCard(String title, String value, double fontSize) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: fontSize)),
            Text(value, style: TextStyle(fontSize: fontSize)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(driver.name)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;
          double padding = width < 600 ? 16 : 32;
          double fontSize = width < 600 ? 16 : 20;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildInfoCard("Driver Name", driver.name, fontSize),
                  buildInfoCard("License Number", driver.licenseNumber, fontSize),
                  buildInfoCard("Status", driver.status, fontSize),

                  if (driver.vehicleId != null)
                    buildInfoCard("Assigned Vehicle", driver.vehicleId!, fontSize),

                  if (driver.tripId != null)
                    buildInfoCard("Ongoing/Last Trip", driver.tripId!, fontSize),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
