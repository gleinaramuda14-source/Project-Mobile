import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpandukPromo extends StatelessWidget {
  const SpandukPromo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width, // buat selebar layar
      height: 203,
      margin: const EdgeInsets.symmetric(vertical: 8), // biar tetap ada jarak atas-bawah
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [
            Color.fromARGB(255, 52, 75, 105), // #CBDAEE
            Color.fromRGBO(66, 84, 107, 0.521), // rgba(156,185,221,0)
          ],
          stops: [0.0, 0.7663],
          transform: GradientRotation(270 * 3.1416 / 180),
        ),
      ),
      child: Stack(
        children: [
          // ======= TEKS DI KIRI =======
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 160, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Today's Deal",
                  style: GoogleFonts.hind(
                    color: Colors.black87,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.normal
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "50% OFF",
                  style: GoogleFonts.hind(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Et provident eos est dolore. Eum libero eligendi molestias aut et quibusdam aspernatur.",
                  style: GoogleFonts.hind(color: Colors.black87, fontSize: 13),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(
                    "Buy It Now",
                    style: GoogleFonts.hind(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // ======= GAMBAR DI KANAN =======
          Positioned(
            top: 0,
            bottom: 0,
            right: 22,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.asset(
                'assets/images/123.png',
                width: 136,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
