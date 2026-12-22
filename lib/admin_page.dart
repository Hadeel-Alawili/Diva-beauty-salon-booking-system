import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'view_bookings_page.dart';
class AdminPage extends StatefulWidget {
  const AdminPage({super.key});
  @override
  State<AdminPage> createState() => _AdminPageState();
}
class _AdminPageState extends State<AdminPage> {
  final DatabaseHelper dbHelper = DatabaseHelper();
  late Future<List<Map<String, dynamic>>> bookings;
  @override
  void initState() {
    super.initState();
    loadBookings();
  }
  void loadBookings() {
    bookings = dbHelper.getBookings();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: bookings,
          builder: (context, snapshot) {
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapshot.hasError) {
              return const Center(
                child: Text("Error Loading Data"),
              );
            }
            List<Map<String, dynamic>> data =
                snapshot.data ?? [];
            double total = 0;
            for (var booking in data) {
              total += (booking['price'] as num).toDouble();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Welcome Admin",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.calendar_month,
                      color: Colors.pinkAccent,
                      size: 35,
                    ),
                    title: const Text("Total Bookings"),
                    subtitle: Text(
                      "${data.length} Bookings",
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.attach_money,
                      color: Colors.pinkAccent,
                      size: 35,
                    ),
                    title: const Text("Total Revenue"),
                    subtitle: Text(
                      "${total.toStringAsFixed(2)} OMR",
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const ViewBookingsPage(),
                      ),
                    );
                    setState(() {
                      loadBookings();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                  child: const Text("Manage Bookings"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}