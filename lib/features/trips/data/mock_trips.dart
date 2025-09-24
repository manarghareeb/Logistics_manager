/*import 'trip_model.dart';

class MockTrips {
  final List<TripModel> trips = [
    //TripModel(id: "t1", pickup: "Cairo", dropoff: "Alexandria"),
    //TripModel(id: "t2", pickup: "Giza", dropoff: "Mansoura"),
  ];
}
*/
import 'trip_model.dart';

class MockTrips {
  final List<TripModel> trips = [
    TripModel(
      id: "T1",
      pickup: "Cairo",
      dropoff: "Alexandria",
      status: "In Progress",
      driverId: "D1",
      vehicleId: "V2",
    ),
    TripModel(
      id: "T2",
      pickup: "Giza",
      dropoff: "Mansoura",
      status: "Pending",
    ),
    TripModel(
      id: "T3",
      pickup: "Hurghada",
      dropoff: "Luxor",
      status: "Completed",
      driverId: "D3",
      vehicleId: "V3",
    ),
  ];
}

