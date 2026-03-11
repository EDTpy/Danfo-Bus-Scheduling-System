import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => BusSchedulingProvider(),
      child: const BusSchedulingApp(),
    ),
  );
}

class BusSchedulingApp extends StatelessWidget {
  const BusSchedulingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CSC 333 Danfo Bus Scheduler',
      theme: ThemeData(
        primarySwatch: Colors.yellow,
        primaryColor: const Color(0xFFFFD700),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFD700),
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const UserSelectionScreen(),
    );
  }
}

// Models
class Bus {
  final String id;
  final String plateNumber;
  final int capacity;
  final String driverName;

  Bus({
    required this.id,
    required this.plateNumber,
    required this.capacity,
    required this.driverName,
  });
}

class Route {
  final String id;
  final String from;
  final String to;
  final double fare;
  final List<String> departureTime;

  Route({
    required this.id,
    required this.from,
    required this.to,
    required this.fare,
    required this.departureTime,
  });
}

class Booking {
  final String id;
  final String passengerName;
  final Route route;
  final String departureTime;
  final DateTime bookingDate;
  final String seatNumber;

  Booking({
    required this.id,
    required this.passengerName,
    required this.route,
    required this.departureTime,
    required this.bookingDate,
    required this.seatNumber,
  });
}

// Provider
class BusSchedulingProvider extends ChangeNotifier {
  final List<Bus> _buses = [
    Bus(
      id: '1',
      plateNumber: 'LAG-123XY',
      capacity: 22,
      driverName: 'Ogunwale John',
    ),
    Bus(
      id: '2',
      plateNumber: 'LAG-456ZT',
      capacity: 10,
      driverName: 'Ogunsola Mojolaoluwa',
    ),
    Bus(
      id: '3',
      plateNumber: 'LAG-789PQ',
      capacity: 18,
      driverName: 'Ohioze Joseph',
    ),
  ];

  final List<Route> _routes = [
    Route(
      id: '1',
      from: 'Oshodi',
      to: 'CMS',
      fare: 500.0,
      departureTime: ['6:00 AM', '8:00 AM', '10:00 AM', '2:00 PM', '5:00 PM'],
    ),
    Route(
      id: '2',
      from: 'Ikeja',
      to: 'Marina',
      fare: 600.0,
      departureTime: ['7:00 AM', '9:00 AM', '12:00 PM', '3:00 PM', '6:00 PM'],
    ),
    Route(
      id: '3',
      from: 'Yaba',
      to: 'Ajah',
      fare: 800.0,
      departureTime: ['6:30 AM', '9:30 AM', '1:00 PM', '4:00 PM', '7:00 PM'],
    ),
    Route(
      id: '4',
      from: 'Surulere',
      to: 'Lekki',
      fare: 700.0,
      departureTime: ['7:30 AM', '10:00 AM', '2:30 PM', '5:30 PM'],
    ),
  ];

  final List<Booking> _bookings = [];

  List<Bus> get buses => _buses;
  List<Route> get routes => _routes;
  List<Booking> get bookings => _bookings;

  void addBooking(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }

  void addBus(Bus bus) {
    _buses.add(bus);
    notifyListeners();
  }

  void addRoute(Route route) {
    _routes.add(route);
    notifyListeners();
  }
}

// User Selection Screen
class UserSelectionScreen extends StatelessWidget {
  const UserSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              const Icon(
                Icons.directions_bus,
                size: 100,
                color: Colors.black87,
              ),
              const SizedBox(height: 20),
              Text(
                'CSC 333 Danfo Bus Schedule',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Your Digital Transport Solution',
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 80),
              _buildUserTypeCard(
                context,
                'Passenger',
                'Book your ride',
                Icons.person,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PassengerScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildUserTypeCard(
                context,
                'Driver',
                'Manage your trips',
                Icons.local_shipping,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DriverScreen()),
                ),
              ),
              const SizedBox(height: 20),
              _buildUserTypeCard(
                context,
                'Admin',
                'Control panel',
                Icons.admin_panel_settings,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdminScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserTypeCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: const Color(0xFFFFD700).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 35, color: Colors.black87),
              ),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }
}

// Passenger Screen
class PassengerScreen extends StatelessWidget {
  const PassengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusSchedulingProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Book Your Ride')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.routes.length,
        itemBuilder: (context, index) {
          final route = provider.routes[index];
          return _buildRouteCard(context, route);
        },
      ),
    );
  }

  Widget _buildRouteCard(BuildContext context, Route route) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingScreen(route: route),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.green[700]),
                  const SizedBox(width: 8),
                  Text(
                    route.from,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.arrow_forward, color: Colors.grey),
                  const SizedBox(width: 16),
                  Icon(Icons.location_on, color: Colors.red[700]),
                  const SizedBox(width: 8),
                  Text(
                    route.to,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '₦${route.fare.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${route.departureTime.length} trips available',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Booking Screen
class BookingScreen extends StatefulWidget {
  final Route route;

  const BookingScreen({super.key, required this.route});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _nameController = TextEditingController();
  String? _selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Booking')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Route Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text('${widget.route.from} → ${widget.route.to}'),
                        const Spacer(),
                        Text(
                          '₦${widget.route.fare.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFA500),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Departure Time',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: widget.route.departureTime.map((time) {
                return ChoiceChip(
                  label: Text(time),
                  selected: _selectedTime == time,
                  onSelected: (selected) {
                    setState(() {
                      _selectedTime = selected ? time : null;
                    });
                  },
                  selectedColor: const Color(0xFFFFD700),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _selectedTime == null || _nameController.text.isEmpty
                    ? null
                    : () {
                        final booking = Booking(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          passengerName: _nameController.text,
                          route: widget.route,
                          departureTime: _selectedTime!,
                          bookingDate: DateTime.now(),
                          seatNumber:
                              'S${(DateTime.now().millisecondsSinceEpoch % 14) + 1}',
                        );

                        Provider.of<BusSchedulingProvider>(
                          context,
                          listen: false,
                        ).addBooking(booking);

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                TicketScreen(booking: booking),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Book Now',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}

// Ticket Screen with QR Code
class TicketScreen extends StatelessWidget {
  final Booking booking;

  const TicketScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final qrData =
        '${booking.id}|${booking.passengerName}|${booking.route.from}-${booking.route.to}|${booking.departureTime}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Ticket'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 16),
            const Text(
              'Booking Confirmed!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    QrImageView(
                      data: qrData,
                      version: QrVersions.auto,
                      size: 200.0,
                    ),
                    const SizedBox(height: 20),
                    const Divider(),
                    const SizedBox(height: 10),
                    _buildInfoRow('Passenger', booking.passengerName),
                    _buildInfoRow('From', booking.route.from),
                    _buildInfoRow('To', booking.route.to),
                    _buildInfoRow('Departure', booking.departureTime),
                    _buildInfoRow('Seat', booking.seatNumber),
                    _buildInfoRow(
                      'Fare',
                      '₦${booking.route.fare.toStringAsFixed(0)}',
                    ),
                    _buildInfoRow(
                      'Date',
                      DateFormat('MMM dd, yyyy').format(booking.bookingDate),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Back to Home',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 16)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// Driver Screen
class DriverScreen extends StatelessWidget {
  const DriverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusSchedulingProvider>(context);
    final myBus = provider.buses.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Driver Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Bus',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('Plate Number', myBus.plateNumber),
                    _buildInfoRow('Driver', myBus.driverName),
                    _buildInfoRow('Capacity', '${myBus.capacity} seats'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Today\'s Bookings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            provider.bookings.isEmpty
                ? const Card(
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: Center(
                        child: Text(
                          'No bookings yet',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.bookings.length,
                    itemBuilder: (context, index) {
                      final booking = provider.bookings[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFFFD700),
                            child: Text(
                              booking.seatNumber,
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(booking.passengerName),
                          subtitle: Text(
                            '${booking.route.from} → ${booking.route.to} at ${booking.departureTime}',
                          ),
                          trailing: Text(
                            '₦${booking.route.fare.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// Admin Screen
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusSchedulingProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildStatCard(
            'Total Buses',
            provider.buses.length.toString(),
            Icons.directions_bus,
          ),
          _buildStatCard(
            'Total Routes',
            provider.routes.length.toString(),
            Icons.route,
          ),
          _buildStatCard(
            'Total Bookings',
            provider.bookings.length.toString(),
            Icons.confirmation_number,
          ),
          _buildStatCard(
            'Revenue',
            '₦${provider.bookings.fold<double>(0, (sum, b) => sum + b.route.fare).toStringAsFixed(0)}',
            Icons.money,
          ),
          const SizedBox(height: 20),
          const Text(
            'All Buses',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...provider.buses.map(
            (bus) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.directions_bus),
                title: Text(bus.plateNumber),
                subtitle: Text(bus.driverName),
                trailing: Text('${bus.capacity} seats'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 30),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: Colors.grey[600])),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
