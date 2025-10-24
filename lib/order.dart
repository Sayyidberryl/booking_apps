import 'package:flutter/material.dart';
import 'payment.dart';

class OrderSummaryPage extends StatelessWidget {
  final String duration;
  final int price;

  const OrderSummaryPage({
    super.key,
    required this.duration,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    int serviceFee = 5000;
    int total = price + serviceFee;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        centerTitle: true,
        title: const Text("Order Summary",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Basketball Court A",
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 16),
                      SizedBox(width: 4),
                      Text("Jalan Cibalok, Blok 31b",
                          style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  infoRow("Date", "Today, Dec 15"),
                  infoRow("Duration", duration),
                  infoRow("Price per Hour", "Rp. 50.000"),
                  const Divider(),
                  infoRow("Subtotal", "Rp. $price"),
                  infoRow("Service Fee", "Rp. 5.000"),
                  const Divider(),
                  infoRow("Total", "Rp. $total", bold: true),
                ],
              ),
            ),
            const SizedBox(height: 20),
            infoBox("Free cancellation up to 5 hours before your booking time."),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        PaymentMethodPage(totalPrice: total),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text("Choose Payment Method"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: Colors.grey.shade600)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget infoBox(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}
