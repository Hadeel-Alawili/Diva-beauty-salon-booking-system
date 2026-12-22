import 'package:flutter/material.dart';
import 'database_helper.dart';
class BookingPage extends StatefulWidget {
  const BookingPage({super.key});
  @override
  State<BookingPage> createState() => _BookingPageState();
}
class _BookingPageState extends State<BookingPage> {
  final nameController = TextEditingController();
  final DatabaseHelper dbHelper = DatabaseHelper();
  String? selectedService;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  double price = 0;
  final Map<String, double> services = {
    'Hair Styling': 15,
    'Makeup': 20,
    'Manicure': 8,
    'Facial Treatment': 12,
  };
  Future<void> chooseDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2028),
    );
    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }
  Future<void> chooseTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }
  Future<void> book() async {
    if (nameController.text.isEmpty ||
        selectedService == null ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all fields'),
        ),
      );
      return;
    }
    String date =
        '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}';
    String time = selectedTime!.format(context);
    await dbHelper.bookAppointment(
      nameController.text,
      selectedService!,
      date,
      time,
      price,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Appointment Booked Successfully!'),
      ),
    );
    nameController.clear();
    setState(() {
      selectedService = null;
      selectedDate = null;
      selectedTime = null;
      price = 0;
    });
  }
  void clear() {
    nameController.clear();
    setState(() {
      selectedService = null;
      selectedDate = null;
      selectedTime = null;
      price = 0;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              'Diva Beauty Salon',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Customer Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: selectedService,
              decoration: const InputDecoration(
                labelText: 'Select Beauty Service',
                border: OutlineInputBorder(),
              ),
              items: services.keys.map((service) {
                return DropdownMenuItem(
                  value: service,
                  child: Text(service),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedService = value;
                  price = services[value]!;
                });
              },
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: chooseDate,
              child: Text(
                selectedDate == null
                    ? 'Choose Date'
                    : 'Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: chooseTime,
              child: Text(
                selectedTime == null
                    ? 'Choose Time'
                    : 'Time: ${selectedTime!.format(context)}',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Total Price: $price OMR',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: book,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
              child: const Text('Book Appointment'),
            ),
            ElevatedButton(
              onPressed: clear,
              child: const Text('Clear'),
            ),
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}