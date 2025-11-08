import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../komponen/cart/item_keranjang.dart';
import '../komponen/cart/tombol_checkout.dart';
import 'checkout_tampilan.dart';
import '../animasi/transisi_halus.dart'; // ✅ import animasi

class CartTampilan extends StatefulWidget {
  const CartTampilan({super.key});

  @override
  State<CartTampilan> createState() => _CartTampilanState();
}

class _CartTampilanState extends State<CartTampilan> {
  final Map<String, double> itemTotals = {};
  final Map<String, int> itemQuantities = {};

  double get subtotal =>
      itemTotals.values.fold(0, (prev, curr) => prev + curr);

  int get totalItems =>
      itemQuantities.values.fold(0, (prev, curr) => prev + curr);

  double discount = 4.0;
  double deliveryCharges = 2.0;

  double get total => subtotal - discount + deliveryCharges;

  void onItemTotalChanged(String name, double total, int quantity) {
    setState(() {
      itemTotals[name] = total;
      itemQuantities[name] = quantity;
    });
  }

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
          "Cart",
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
          children: [
            ItemKeranjang(
              name: "Watch",
              brand: "Rolex",
              price: 40.0,
              image: "assets/images/banner.png",
              onTotalChanged: (total, qty) =>
                  onItemTotalChanged("Watch", total, qty),
            ),
            ItemKeranjang(
              name: "Airpods",
              brand: "Apple",
              price: 333.0,
              image: "assets/images/banner.png",
              onTotalChanged: (total, qty) =>
                  onItemTotalChanged("Airpods", total, qty),
            ),
            ItemKeranjang(
              name: "Hoodie",
              brand: "Puma",
              price: 50.0,
              image: "assets/images/banner.png",
              onTotalChanged: (total, qty) =>
                  onItemTotalChanged("Hoodie", total, qty),
            ),

            const SizedBox(height: 24),

            Container(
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
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 12),
                  _buildSummaryRow("Items", "$totalItems"),
                  _buildSummaryRow("Subtotal", "\$${subtotal.toStringAsFixed(2)}"),
                  _buildSummaryRow("Discount", "-\$${discount.toStringAsFixed(2)}"),
                  _buildSummaryRow("Delivery Charges", "\$${deliveryCharges.toStringAsFixed(2)}"),
                  const Divider(),
                  _buildSummaryRow("Total", "\$${total.toStringAsFixed(2)}",
                      isBold: true, fontSize: 18),
                ],
              ),
            ),

            const SizedBox(height: 24),

            TombolCheckout(
              onPressed: () {
                // 🎞️ Navigasi ke halaman Checkout dengan efek animasi
                Navigator.of(context).push(
                  TransisiHalus(
                    halaman: CheckoutTampilan(totalBelanja: total),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value,
      {bool isBold = false, double fontSize = 14}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                  fontSize: fontSize,
                  fontWeight: isBold ? FontWeight.w600 : FontWeight.w400)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: fontSize,
                  fontWeight: isBold ? FontWeight.w600 : FontWeight.w400)),
        ],
      ),
    );
  }
}
