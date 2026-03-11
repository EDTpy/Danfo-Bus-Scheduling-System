import '../../models/data_models.dart/data_models.dart'
    show BusStop, BusRoute, Trip;
import '../models/data_models.dart';

class MockDataService {
  // Define Route A: Ikeja to Berger
  static final List<BusStop> routeAStops = [
    BusStop(id: 's1', name: 'Ikeja Underbridge', priceIndex: 0),
    BusStop(id: 's2', name: 'Maryland Mall', priceIndex: 200),
    BusStop(id: 's3', name: 'Ojota Bus Stop', priceIndex: 350),
    BusStop(id: 's4', name: 'Berger', priceIndex: 500),
  ];

  static final BusRoute routeA = BusRoute(
    id: 'route_A',
    name: 'Ikeja <-> Berger',
    stops: routeAStops,
  );

  // Fake Trips Schedule
  static List<Trip> getTrips() {
    return [
      Trip(
        id: 't1',
        routeId: 'route_A',
        departureTime: DateTime.now().add(const Duration(hours: 1)),
        seatsTotal: 14,
        seatsAvailable: 3,
        busPlate: 'LAG-442-XY',
      ),
      Trip(
        id: 't2',
        routeId: 'route_A',
        departureTime: DateTime.now().add(const Duration(hours: 2)),
        seatsTotal: 14,
        seatsAvailable: 12,
        busPlate: 'LAG-881-AB',
      ),
    ];
  }
}
