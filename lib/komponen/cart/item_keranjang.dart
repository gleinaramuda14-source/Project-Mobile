// lib/komponen/cart/item_keranjang.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ItemKeranjang extends StatefulWidget {
  final String name;
  final String brand;
  final double price;
  final String image;
  final void Function(double total, int quantity) onTotalChanged; // callback

  const ItemKeranjang({
    super.key,
    required this.name,
    required this.brand,
    required this.price,
    required this.image,
    required this.onTotalChanged,
  });

  @override
  State<ItemKeranjang> createState() => _ItemKeranjangState();
}

class _ItemKeranjangState extends State<ItemKeranjang> {
  int quantity = 2;

  double get totalPrice => widget.price * quantity;

  void _updateQuantity(int newQty) {
    setState(() {
      quantity = newQty;
    });

    // Kirim update ke parent
    widget.onTotalChanged(totalPrice, quantity);
  }

  @override
  void initState() {
    super.initState();
    // Kirim nilai awal ke parent setelah frame pertama agar parent tahu initial totals
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onTotalChanged(totalPrice, quantity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar produk
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.image,
              width: 85,
              height: 85,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),

          // Info produk + tombol
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nama + ikon hapus
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.name,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            widget.brand,
                            style: GoogleFonts.poppins(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: const Icon(Icons.delete_outline,
                          color: Colors.red, size: 25),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${widget.name} dihapus dari keranjang'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                        // jika ingin agar penghapusan juga memberitahu parent, bisa panggil:
                        // widget.onTotalChanged(0.0, 0);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // Harga total item + tombol jumlah
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Harga total per item (dolar)
                    Text(
                      "\$${totalPrice.toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),

                    // Tombol jumlah (- 02 +)
                    Row(
                      children: [
                        // Minus
                        Container(
                          width: 25,
                          height: 25,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF1E6FF),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.remove, size: 16),
                            color: Colors.deepPurple,
                            onPressed: () {
                              if (quantity > 1) _updateQuantity(quantity - 1);
                            },
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Jumlah
                        Text(
                          "$quantity",
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Plus
                        Container(
                          width: 25,
                          height: 25,
                          decoration: const BoxDecoration(
                            color: Colors.deepPurple,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.add, size: 16),
                            color: Colors.white,
                            onPressed: () {
                              _updateQuantity(quantity + 1);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
