class BusStop {
  final String id;
  final String name;
  final int priceIndex; // The "Distance" value (e.g., 0, 200, 500)

  BusStop({required this.id, required this.name, required this.priceIndex});
}

class BusRoute {
  final String id;
  final String name;
  final List<BusStop> stops;

  BusRoute({required this.id, required this.name, required this.stops});
}

class Trip {
  final String id;
  final String routeId;
  final DateTime departureTime;
  final int seatsTotal;
  final int seatsAvailable;
  final String busPlate;

  Trip({
    required this.id,
    required this.routeId,
    required this.departureTime,
    required this.seatsTotal,
    required this.seatsAvailable,
    required this.busPlate,
  });
}

class Booking {
  final String bookingId;
  final String passengerName;
  final String tripId;
  final String routeName;
  final String pickupName;
  final String dropoffName;
  final int price;
  final DateTime timestamp;

  Booking({
    required this.bookingId,
    required this.passengerName,
    required this.tripId,
    required this.routeName,
    required this.pickupName,
    required this.dropoffName,
    required this.price,
    required this.timestamp,
  });
}
