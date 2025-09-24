import 'package:flutter/material.dart';
import 'package:drb_logistics_task/features/drivers/presentation/screens/drivers_screen.dart';
import 'package:drb_logistics_task/features/vehicles/presentation/screens/vehicles_screen.dart';
import 'package:drb_logistics_task/features/trips/presentation/screens/trips_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    DriversScreen(),
    VehiclesScreen(),
    TripsScreen(),
  ];

  final List<String> titles = [
    "Drivers",
    "Vehicles",
    "Trips",
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        centerTitle: true,
      ),
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Drivers",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: "Vehicles",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.route),
            label: "Trips",
          ),
        ],
      ),
    );
  }
}
