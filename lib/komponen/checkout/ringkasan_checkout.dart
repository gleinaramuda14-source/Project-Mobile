import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RingkasanCheckout extends StatelessWidget {
  final double total;

  const RingkasanCheckout({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    const double discount = 4.0;
    const double delivery = 2.0;
    final double grandTotal = total - discount + delivery;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Ringkasan Pembayaran",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 12),
          _buildRow("Subtotal", "\$${total.toStringAsFixed(2)}"),
          _buildRow("Discount", "-\$${discount.toStringAsFixed(2)}"),
          _buildRow("Delivery Charges", "\$${delivery.toStringAsFixed(2)}"),
          const Divider(),
          _buildRow(
            "Total",
            "\$${grandTotal.toStringAsFixed(2)}",
            isBold: true,
            fontSize: 18,
          ),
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
