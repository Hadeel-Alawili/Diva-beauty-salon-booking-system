import 'package:flutter/material.dart';
import 'database_helper.dart';
class EditBookingPage extends StatefulWidget {
  final Map<String, dynamic> booking;
  const EditBookingPage({
    super.key,
    required this.booking,
  });
  @override
  State<EditBookingPage> createState() =>
      _EditBookingPageState();
}
class _EditBookingPageState extends State<EditBookingPage> {
  final DatabaseHelper dbHelper = DatabaseHelper();
  late TextEditingController nameController;
  late String selectedService;
  late String selectedDate;
  late String selectedTime;
  final Map<String, double> services = {
    "Hair Styling": 15,
    "Makeup": 20,
    "Manicure": 8,
    "Facial Treatment": 12,
  };
  double price = 0;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(
      text: widget.booking['customer_name'],
    );
    selectedService = widget.booking['service'];
    selectedDate = widget.booking['date'];
    selectedTime = widget.booking['time'];
    price = (widget.booking['price'] as num).toDouble();
  }
  Future<void> update() async {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter customer name")),
      );
      return;
    }
    await dbHelper.updateBooking(
      widget.booking['id'],
      nameController.text,
      selectedService,
      selectedDate,
      selectedTime,
      price,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Booking Updated Successfully"),
      ),
    );
    Navigator.pop(context, true);
  }
  Future<void> chooseDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(selectedDate) ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() {
        selectedDate = date.toString().split(' ')[0];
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
        selectedTime = time.format(context);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Booking"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Customer Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: selectedService,
              decoration: const InputDecoration(
                labelText: "Service",
                border: OutlineInputBorder(),
              ),
              items: services.keys.map((service) {
                return DropdownMenuItem(
                  value: service,
                  child: Text(service),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedService = value;
                    price = services[value]!;
                  });
                }
              },
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: chooseDate,
              child: Text("Date: $selectedDate"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: chooseTime,
              child: Text("Time: $selectedTime"),
            ),
            const SizedBox(height: 15),
            Text(
              "Price: $price OMR",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: update,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text("Save Changes"),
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