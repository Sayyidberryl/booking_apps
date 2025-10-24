import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package_duration.dart';

class CourtDetailPage extends StatelessWidget {
  final String courtName;
  final String image;
  final String price;

  const CourtDetailPage({
    super.key,
    required this.courtName,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
         
            Stack(
              children: [
                Image.asset(
                  image,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white70,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),

          
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
               
                    Center(
                      child: Text(
                        courtName,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

            
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        infoItem(Icons.calendar_today, "Senin - Minggu"),
                        infoItem(Icons.access_time, "08:00 - 20:00"),
                        infoItem(Icons.attach_money, price),
                      ],
                    ),

                    const SizedBox(height: 20),

            
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                      "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "
                      "Ut enim ad minim veniam.",
                      style: GoogleFonts.poppins(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          extraImage(image),
                          const SizedBox(width: 12),
                          extraImage(image),
                          const SizedBox(width: 12),
                          extraImage(image),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

   
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
             
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        )
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite_border),
                    ),
                  ),
                  const SizedBox(width: 12),

          
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PackageDurationPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Book Now",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoItem(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.black87, size: 22),
        const SizedBox(height: 4),
        Text(
          text,
          style: GoogleFonts.poppins(fontSize: 13),
        ),
      ],
    );
  }

  Widget extraImage(String img) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        img,
        height: 120,
        width: 180,
        fit: BoxFit.cover,
      ),
    );
  }
}
