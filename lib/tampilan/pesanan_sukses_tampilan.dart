import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../komponen/sukses/ringkasan_pesanan_sukses.dart';
import 'beranda_tampilan.dart';

class PesananSuksesTampilan extends StatelessWidget {
  final double totalBelanja;
  final String metodePembayaran;

  const PesananSuksesTampilan({
    super.key,
    required this.totalBelanja,
    required this.metodePembayaran,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_outline,
                color: Colors.green,
                size: 100,
              ),
              const SizedBox(height: 20),
              Text(
                "Pesanan Berhasil!",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Terima kasih telah berbelanja dengan kami.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 30),

              // Ringkasan Pesanan
              RingkasanPesananSukses(
                totalBelanja: totalBelanja,
                metodePembayaran: metodePembayaran,
              ),

              const SizedBox(height: 40),

              // Tombol Kembali ke Beranda
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BerandaTampilan(),
                      ),
                      (route) => false,
                    );
                  },
                  child: Text(
                    "Kembali ke Beranda",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
