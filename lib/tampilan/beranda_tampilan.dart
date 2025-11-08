import 'package:flutter/material.dart';
import '../komponen/kolom_pencarian.dart';
import '../komponen/spanduk_promo.dart';
import '../komponen/bagian_freelancer_teratas.dart';
import '../komponen/bagian_layanan_teratas.dart';
import '../komponen/bagian_pemesanan_terbaik.dart';
import '../komponen/bagian_workshop_rekomendasi.dart';
import 'cart_tampilan.dart';
import '../animasi/transisi_halus.dart'; // ✅ import animasi

class BerandaTampilan extends StatelessWidget {
  const BerandaTampilan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "E-Commers",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notifikasi diklik")),
              );
            },
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              // 🎞️ Navigasi ke halaman Cart dengan efek fade+zoom
              Navigator.of(context).push(
                TransisiHalus(halaman: const CartTampilan()),
              );
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      drawer: const Drawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: const [
            KolomPencarian(),
            SizedBox(height: 4),
            SpandukPromo(),
            SizedBox(height: 20),
            BagianFreelancerTeratas(),
            SizedBox(height: 20),
            BagianLayananTeratas(),
            SizedBox(height: 20),
            BagianPemesananTerbaik(),
            SizedBox(height: 20),
            BagianWorkshopRekomendasi(),
          ],
        ),
      ),
    );
  }
}
