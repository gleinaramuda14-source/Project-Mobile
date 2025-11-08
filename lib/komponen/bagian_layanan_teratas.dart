import 'package:flutter/material.dart';
import '../model/freelancer_model.dart';
import 'judul_bagian.dart';

class BagianLayananTeratas extends StatelessWidget {
  const BagianLayananTeratas({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Freelancer> layananList = [
      Freelancer(
          nama: 'Miss Zachary Will',
          profesi: 'Beautician',
          rating: 4.9,
          gambar: 'assets/images/service3.png'),
      Freelancer(
          nama: 'Miss Zachary Will',
          profesi: 'Beautician',
          rating: 4.9,
          gambar: 'assets/images/service3.png'),
      Freelancer(
          nama: 'Miss Zachary Will',
          profesi: 'Beautician',
          rating: 4.9,
          gambar: 'assets/images/service3.png'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const JudulBagian(judul: "Top Services"),
        const SizedBox(height: 12),

        Column(
          children: layananList.asMap().entries.map((entry) {
            final index = entry.key;
            final layanan = entry.value;

            return TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: Duration(milliseconds: 600 + (index * 150)),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, (1 - value) * 30),
                    child: child,
                  ),
                );
              },
              child: _LayananCard(layanan: layanan),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _LayananCard extends StatefulWidget {
  final Freelancer layanan;
  const _LayananCard({required this.layanan});

  @override
  State<_LayananCard> createState() => _LayananCardState();
}

class _LayananCardState extends State<_LayananCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _hover ? 1.02 : 1.0,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _hover = true),
          onTapUp: (_) => setState(() => _hover = false),
          onTapCancel: () => setState(() => _hover = false),
          child: Container(
            margin: const EdgeInsets.only(bottom: 30),
            height: 190,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // ======= GAMBAR DI KIRI (50%) =======
                Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: _hover
                          ? [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              )
                            ]
                          : [],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        widget.layanan.gambar!,
                        width: MediaQuery.of(context).size.width * 0.5,
                        height: 190,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                // ======= CARD PUTIH MENUMPUK DI ATAS GAMBAR =======
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.35,
                  top: 25,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: MediaQuery.of(context).size.width * 0.55,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(
                              _hover ? 0.2 : 0.1), // efek dinamis
                          blurRadius: _hover ? 15 : 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Profil mini + nama + profesi
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: Image.asset(
                                widget.layanan.gambar!,
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.layanan.nama,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  widget.layanan.profesi,
                                  style: TextStyle(
                                    color: Colors.purple[400],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Deskripsi singkat
                        const Text(
                          "Doloribus saepe aut necessitat qui non qui.",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Rating + Tombol Book Now
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1EBFF),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Color(0xFF7A4FF3),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    widget.layanan.rating.toString(),
                                    style: const TextStyle(
                                      color: Colors.black87,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF9B8CF5),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: _hover ? 4 : 0,
                              ),
                              child: const Text(
                                "Book Now",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
