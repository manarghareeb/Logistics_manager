import 'package:drb_logistics_task/features/drivers/data/driver_model.dart';
import 'package:flutter/material.dart';

class DriverCard extends StatelessWidget {
  final DriverModel driver;
  final VoidCallback onTap;

  const DriverCard({super.key, required this.driver, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.person, size: 40, color: Colors.blue),
        title: Text(driver.name),
        subtitle: Text("License: ${driver.licenseNumber}"),
        trailing: Text(
          driver.status,
          style: TextStyle(
            color: driver.status == "Available" ? Colors.green : Colors.red,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
