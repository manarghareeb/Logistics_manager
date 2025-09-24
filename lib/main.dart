import 'package:drb_logistics_task/features/drivers/viewmodel/driver_viewmodel.dart';
import 'package:drb_logistics_task/features/splash/presentation/screens/splash_screen.dart';
import 'package:drb_logistics_task/features/trips/viewmodel/trip_viewmodel.dart';
import 'package:drb_logistics_task/features/vehicles/viewmodel/vehicle_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DriverViewModel()),
        ChangeNotifierProvider(create: (_) => VehicleViewModel()),
        ChangeNotifierProvider(create: (_) => TripViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "DRB Logistics Task",
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const SplashScreen(),
      ),
    );
  }
}
