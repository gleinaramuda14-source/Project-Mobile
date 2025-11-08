import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../komponen/checkout/form_alamat.dart';
import '../komponen/checkout/metode_pembayaran.dart';
import '../komponen/checkout/ringkasan_checkout.dart';
import 'pesanan_sukses_tampilan.dart';
import '../animasi/transisi_halus.dart'; // ✅ animasi transisi

class CheckoutTampilan extends StatelessWidget {
  final double totalBelanja;

  const CheckoutTampilan({super.key, required this.totalBelanja});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Checkout",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FormAlamat(),
            const SizedBox(height: 16),
            const MetodePembayaran(),
            const SizedBox(height: 16),
            RingkasanCheckout(total: totalBelanja),
            const SizedBox(height: 24),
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
                  Navigator.pushReplacement(
                    context,
                    TransisiHalus(
                      halaman: PesananSuksesTampilan(
                        totalBelanja: totalBelanja,
                        metodePembayaran: "Transfer Bank",
                      ),
                    ),
                  );
                },
                child: Text(
                  "Konfirmasi Pesanan",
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
    );
  }
}
