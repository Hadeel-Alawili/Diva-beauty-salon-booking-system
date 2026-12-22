import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'booking_page.dart';
import 'view_bookings_page.dart';
import 'admin_login_page.dart';
import 'transaction_page.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Diva Beauty Salon"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome to Diva Beauty Salon",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Choose your beauty service",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  serviceCard(
                    "Hair Styling",
                    "15 OMR",
                    Icons.content_cut,
                  ),
                  serviceCard(
                    "Makeup",
                    "20 OMR",
                    Icons.brush,
                  ),
                  serviceCard(
                    "Manicure",
                    "8 OMR",
                    Icons.spa,
                  ),
                  serviceCard(
                    "Facial Treatment",
                    "12 OMR",
                    Icons.face,
                  ),
                ],
              ),
            ),
            // Book Appointment
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BookingPage(),
                    ),
                  );
                },
                child: const Text("Book Appointment"),
              ),
            ),
            const SizedBox(height: 10),
            // View Bookings
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ViewBookingsPage(),
                    ),
                  );
                },
                child: const Text("View Bookings"),
              ),
            ),
            const SizedBox(height: 10),
            // Transaction
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TransactionPage(),
                    ),
                  );
                },
                child: const Text("Transaction"),
              ),
            ),
            const SizedBox(height: 10),
            // Admin Dashboard
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdminLoginPage(),
                    ),
                  );
                },
                child: const Text("Admin Dashboard"),
              ),
            ),
            const SizedBox(height: 10),
            // Close Application
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  SystemNavigator.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: const Text("Close Application"),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget serviceCard(String name, String price, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.pinkAccent,
          size: 35,
        ),
        title: Text(name),
        subtitle: Text(price),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}