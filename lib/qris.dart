import 'package:flutter/material.dart';
import 'success.dart';

class QRISPaymentPage extends StatelessWidget {
  final int total;
  const QRISPaymentPage({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        centerTitle: true,
        title: const Text("QRIS Payment",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Text("Payment Amount",
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
            Text("Rp ${total.toStringAsFixed(0)}",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 22)),
            const SizedBox(height: 20),
            Container(
              height: 200,
              width: 200,
              color: Colors.grey.shade300, 
              child: const Icon(Icons.qr_code, size: 150),
            ),
            const SizedBox(height: 20),
            const Text("Scan to Pay",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            const SizedBox(height: 6),
            const Text(
              "Open your e-wallet app and scan the QR code above.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const BookingSuccessPage()),
                );
              },
              icon: const Icon(Icons.check),
              label: const Text("I Have Paid"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.share, size: 20),
                SizedBox(width: 4),
                Text("Share   "),
                Icon(Icons.download, size: 20),
                SizedBox(width: 4),
                Text("Save"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
