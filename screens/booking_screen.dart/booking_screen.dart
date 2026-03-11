import 'package:flutter/material.dart';
import '../../models/data_models.dart/data_models.dart'
    show BusStop, BusRoute, Trip, Booking;
import '../models/data_models.dart';
import '../ticket_screen.dart/ticket_screen.dart' show TicketScreen;
import 'ticket_screen.dart';

class BookingScreen extends StatefulWidget {
  final Trip trip;
  final BusRoute route;

  const BookingScreen({super.key, required this.trip, required this.route});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  BusStop? pickupStop;
  BusStop? dropoffStop;
  final TextEditingController _nameController = TextEditingController();
  int totalFare = 0;

  @override
  void initState() {
    super.initState();
    // Pre-select first stop as default pickup
    pickupStop = widget.route.stops.first;
  }

  void calculateFare() {
    if (pickupStop != null && dropoffStop != null) {
      setState(() {
        // The Logic: Dropoff Index - Pickup Index
        // If result is negative (going backwards), handle it (absolute value)
        int calculated = dropoffStop!.priceIndex - pickupStop!.priceIndex;
        totalFare = calculated > 0 ? calculated : 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Filter dropoff stops: Can only show stops AFTER the pickup stop
    List<BusStop> availableDropoffs = widget.route.stops.where((stop) {
      if (pickupStop == null) return true;
      return stop.priceIndex > pickupStop!.priceIndex;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Book Your Seat")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Passenger Details
            const Text(
              "Passenger Details",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 24),

            // 2. Select Stops
            const Text(
              "Trip Details",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  // Pickup Dropdown
                  DropdownButtonFormField<BusStop>(
                    initialValue: pickupStop,
                    decoration: const InputDecoration(
                      labelText: "Pickup Location",
                    ),
                    items: widget.route.stops.map((stop) {
                      return DropdownMenuItem(
                        value: stop,
                        child: Text(stop.name),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        pickupStop = val;
                        dropoffStop = null; // Reset dropoff if pickup changes
                        totalFare = 0;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  // Dropoff Dropdown
                  DropdownButtonFormField<BusStop>(
                    initialValue: dropoffStop,
                    decoration: const InputDecoration(
                      labelText: "Drop-off Location",
                    ),
                    items: availableDropoffs.map((stop) {
                      return DropdownMenuItem(
                        value: stop,
                        child: Text(stop.name),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        dropoffStop = val;
                        calculateFare();
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 3. Price Display
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    "Total Fare",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "₦$totalFare",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 4. Pay Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
                onPressed: (totalFare > 0 && _nameController.text.isNotEmpty)
                    ? () {
                        // Create booking object
                        final booking = Booking(
                          bookingId:
                              "TKT-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}",
                          passengerName: _nameController.text,
                          tripId: widget.trip.id,
                          routeName: widget.route.name,
                          pickupName: pickupStop!.name,
                          dropoffName: dropoffStop!.name,
                          price: totalFare,
                          timestamp: DateTime.now(),
                        );

                        // Navigate to Ticket
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                TicketScreen(booking: booking),
                          ),
                        );
                      }
                    : null, // Disable if invalid
                child: const Text(
                  "Pay & Book",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
