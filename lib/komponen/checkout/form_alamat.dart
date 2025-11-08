import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FormAlamat extends StatelessWidget {
  const FormAlamat({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Alamat Pengiriman",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),

          // 🟣 Nama Penerima
          TextField(
            decoration: InputDecoration(
              labelText: "Nama Penerima",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
          ),
          const SizedBox(height: 12),

          // 🟣 Alamat Lengkap (tinggi disamakan)
          TextField(
            decoration: InputDecoration(
              labelText: "Alamat Lengkap",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
            maxLines: 1, // ubah dari 2 ke 1 biar sama tinggi
          ),
          const SizedBox(height: 12),

          // 🟣 Nomor Telepon
          TextField(
            decoration: InputDecoration(
              labelText: "Nomor Telepon",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
            keyboardType: TextInputType.phone,
          ),
        ],
      ),
    );
  }
}
