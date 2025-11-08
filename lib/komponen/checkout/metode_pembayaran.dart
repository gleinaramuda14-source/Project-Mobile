import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MetodePembayaran extends StatefulWidget {
  const MetodePembayaran({super.key});

  @override
  State<MetodePembayaran> createState() => _MetodePembayaranState();
}

class _MetodePembayaranState extends State<MetodePembayaran> {
  String metode = "Transfer Bank";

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
          Text("Metode Pembayaran",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 12),
          RadioListTile<String>(
            title: const Text("Transfer Bank"),
            value: "Transfer Bank",
            groupValue: metode,
            onChanged: (value) => setState(() => metode = value!),
          ),
          RadioListTile<String>(
            title: const Text("Kartu Kredit/Debit"),
            value: "Kartu Kredit/Debit",
            groupValue: metode,
            onChanged: (value) => setState(() => metode = value!),
          ),
          RadioListTile<String>(
            title: const Text("COD (Bayar di Tempat)"),
            value: "COD (Bayar di Tempat)",
            groupValue: metode,
            onChanged: (value) => setState(() => metode = value!),
          ),
        ],
      ),
    );
  }
}
