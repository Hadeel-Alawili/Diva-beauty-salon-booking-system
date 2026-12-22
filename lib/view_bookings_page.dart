import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'edit_booking_page.dart';
class ViewBookingsPage extends StatefulWidget {
  const ViewBookingsPage({super.key});
  @override
  State<ViewBookingsPage> createState() => _ViewBookingsPageState();
}
class _ViewBookingsPageState extends State<ViewBookingsPage> {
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
  Future<void> deleteBooking(int id) async {
    await dbHelper.deleteBooking(id);
    setState(() {
      loadBookings();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Booking Deleted Successfully"),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("View Bookings"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: bookings,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text("Error Loading Bookings"),
            );
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No Bookings Found"),
            );
          }
          List<Map<String, dynamic>> data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              var booking = data[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: const Icon(
                    Icons.calendar_month,
                    color: Colors.pinkAccent,
                  ),
                  title: Text(
                    booking['customer_name'].toString(),
                  ),
                  subtitle: Text(
                    "Service: ${booking['service']}\n"
                        "Date: ${booking['date']}\n"
                        "Time: ${booking['time']}\n"
                        "Price: ${booking['price']} OMR",
                  ),
                  onTap: () async {
                    bool? result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditBookingPage(
                          booking: booking,
                        ),
                      ),
                    );
                    if (result == true && mounted) {
                      setState(() {
                        loadBookings();
                      });
                    }
                  },
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      deleteBooking(booking['id'] as int);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
