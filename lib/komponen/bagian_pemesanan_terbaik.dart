import 'package:flutter/material.dart';
import '../model/freelancer_model.dart';
import 'judul_bagian.dart';
import 'spanduk_promo_booking.dart';

class BagianPemesananTerbaik extends StatelessWidget {
  const BagianPemesananTerbaik({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Freelancer> daftarBooking = [
      Freelancer(
        nama: 'Miss Zachary Will',
        profesi: 'Beautician',
        rating: 4.9,
        gambar: 'assets/images/service1.png',
      ),
      Freelancer(
        nama: 'Miss Zachary Will',
        profesi: 'Beautician',
        rating: 4.9,
        gambar: 'assets/images/service2.png',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const JudulBagian(judul: "Best Bookings"),
        const SizedBox(height: 12),
        const SpandukPromoBooking(),
        const SizedBox(height: 16),

        // 🔽 Daftar booking vertikal
        Column(
          children: daftarBooking.map((freelancer) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🖼️ Gambar besar
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    freelancer.gambar!,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),

                // 👩‍🎨 Baris info utama
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Foto kecil bulat
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        freelancer.gambar!,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Nama + profesi di satu baris
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            freelancer.nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            freelancer.profesi,
                            style: const TextStyle(
                              color: Color(0xFF4A90E2),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ⭐ Rating di kanan
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.purple[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star,
                              color: Colors.purple, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            freelancer.rating.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // 📝 Deskripsi di bawah baris utama
                const SizedBox(height: 6),
                const Padding(
                  padding: EdgeInsets.only(left: 54), // sejajarkan ke teks
                  child: Text(
                    "Occaecati aut nam beatae quo non deserunt consequatur.",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
