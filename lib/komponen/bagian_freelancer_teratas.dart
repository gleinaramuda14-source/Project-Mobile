import 'package:flutter/material.dart';
import '../model/freelancer_model.dart';

class BagianFreelancerTeratas extends StatefulWidget {
  const BagianFreelancerTeratas({super.key});

  @override
  State<BagianFreelancerTeratas> createState() => _BagianFreelancerTeratasState();
}

class _BagianFreelancerTeratasState extends State<BagianFreelancerTeratas>
    with SingleTickerProviderStateMixin {
  final List<bool> _visibleList = [];

  @override
  void initState() {
    super.initState();
    _animateItems();
  }

  void _animateItems() async {
    // buat animasi muncul satu per satu
    for (int i = 0; i < 4; i++) {
      await Future.delayed(Duration(milliseconds: 150));
      if (mounted) {
        setState(() {
          _visibleList.add(true);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Freelancer> freelancerList = [
      Freelancer(
        nama: 'Wade Warren',
        profesi: 'Beautician',
        rating: 4.9,
        gambar: 'assets/images/freelancer1.png',
      ),
      Freelancer(
        nama: 'Wade Warren',
        profesi: 'Beautician',
        rating: 4.9,
        gambar: 'assets/images/freelancer2.png',
      ),
      Freelancer(
        nama: 'Wade Warren',
        profesi: 'Beautician',
        rating: 4.9,
        gambar: 'assets/images/freelancer3.png',
      ),
      Freelancer(
        nama: 'Wade Warren',
        profesi: 'Beautician',
        rating: 4.9,
        gambar: 'assets/images/freelancer4.png',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              color: Colors.blue,
              child: const Text(
                "Top Rated Freelances",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(
                "View All",
                style: TextStyle(
                  color: Colors.blue[800],
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Daftar freelancer horizontal
        SizedBox(
          height: 190,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: freelancerList.length,
            itemBuilder: (context, index) {
              final freelancer = freelancerList[index];
              final isVisible = index < _visibleList.length && _visibleList[index];

              return AnimatedOpacity(
                duration: const Duration(milliseconds: 500),
                opacity: isVisible ? 1.0 : 0.0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  transform: Matrix4.translationValues(
                      isVisible ? 0 : 30, 0, 0), // slide dari kanan ke kiri
                  curve: Curves.easeOut,
                  child: Container(
                    width: 130,
                    margin: EdgeInsets.only(
                      left: index == 0 ? 0 : 10,
                      right: index == freelancerList.length - 1 ? 12 : 0,
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        // Card putih
                        Positioned(
                          top: 40,
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 6,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 45, left: 8, right: 8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    freelancer.nama,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    freelancer.profesi,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.purple[50],
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.star,
                                            size: 16, color: Colors.purple),
                                        const SizedBox(width: 4),
                                        Text(
                                          freelancer.rating.toString(),
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Avatar freelancer
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 37,
                            backgroundImage: AssetImage(freelancer.gambar!),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
