import 'package:flutter/material.dart';
class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});
  @override
  State<TransactionPage> createState() => _TransactionPageState();
}
class _TransactionPageState extends State<TransactionPage> {
  final TextEditingController quantityController =
  TextEditingController();
  String? selectedService = "Hair Styling";
  double price = 15;
  double total = 0;
  String message = "";
  final Map<String, double> services = {
    "Hair Styling": 15,
    "Makeup": 20,
    "Manicure": 8,
    "Facial Treatment": 12,
  };
  void calculate() {
    int? quantity = int.tryParse(quantityController.text);
    if (quantity == null || quantity <= 0) {
      setState(() {
        message = "Please enter a valid quantity";
        total = 0;
      });
      return;
    }
    setState(() {
      total = price * quantity;
      message = "Calculation Successful";
    });
  }
  void reset() {
    setState(() {
      quantityController.clear();
      selectedService = "Hair Styling";
      price = 15;
      total = 0;
      message = "";
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transaction"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Calculate Your Payment",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            DropdownButtonFormField<String>(
              value: selectedService,
              decoration: const InputDecoration(
                labelText: "Select Service",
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
                  total = 0;
                  message = "";
                });
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Number of Sessions",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Price: $price OMR",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: const Text("Calculate"),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: reset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: const Text("Reset"),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Total Amount: ${total.toStringAsFixed(2)} OMR",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    quantityController.dispose();
    super.dispose();
  }
}