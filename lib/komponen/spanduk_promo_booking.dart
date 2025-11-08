import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpandukPromoBooking extends StatelessWidget {
  const SpandukPromoBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 230, // ✅ tambah sedikit tinggi supaya aman
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [
            Color.fromARGB(255, 52, 75, 105),
            Color.fromRGBO(156, 185, 221, 0),
          ],
          stops: [0.0, 0.7663],
          transform: GradientRotation(270 * 3.1416 / 180),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 138, 135, 135).withOpacity(0.1),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // ======= TEKS DI KIRI =======
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 150, 12), // ✅ kurangi padding bawah
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Deal Of The Day",
                  style: GoogleFonts.hind(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Flat 60% OFF",
                  style: GoogleFonts.hind(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Aliquid soluta sed repellendus dignissimos culpa id.\nDolorem molestias itaque neque similique.",
                  style: GoogleFonts.hind(
                    color: Colors.black87,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),

                // ======= BAGIAN WAKTU =======
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildTimeText("06"),
                    const Text(
                      " : ",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    _buildTimeText("34"),
                    const Text(
                      " : ",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    // Dua angka terakhir (14 & 15) bersusun
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "14",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey, // abu-abu
                            height: 1.0,
                          ),
                        ),
                        Text(
                          "15",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 8), // ✅ jarak bawah tombol dikurangi

                // ======= TOMBOL SHOP NOW =======
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    "Shop Now",
                    style: GoogleFonts.hind(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // ======= GAMBAR DI KANAN =======
          Positioned(
            top: 20,
            bottom: 20,
            right: 22,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/images/deal_banner.png',
                width: 136,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeText(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }
}
