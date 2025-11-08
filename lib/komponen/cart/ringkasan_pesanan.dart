import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RingkasanPesanan extends StatelessWidget {
  const RingkasanPesanan({super.key});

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
          Text("Order Summary",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              )),
          const SizedBox(height: 12),
          _buildRow("Items", "3"),
          _buildRow("Subtotal", "\$423"),
          _buildRow("Discount", "\$4"),
          _buildRow("Delivery Charges", "\$2"),
          const Divider(),
          _buildRow("Total", "\$423", isBold: true, fontSize: 18),
        ],
      ),
    );
  }

  Widget _buildRow(String title, String value,
      {bool isBold = false, double fontSize = 14}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: fontSize,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: fontSize,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
