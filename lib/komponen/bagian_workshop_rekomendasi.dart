import 'package:flutter/material.dart';

class BagianWorkshopRekomendasi extends StatelessWidget {
  const BagianWorkshopRekomendasi({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> workshops = [
      {
        'nama': 'Miss Zachary Will',
        'profesi': 'Beautician',
        'deskripsi': 'Occaecati aut nam beatae quo non deserunt consequatur.',
        'gambar': 'assets/images/banner1.png',
      },
      {
        'nama': 'Miss Zachary Will',
        'profesi': 'Beautician',
        'deskripsi': 'Occaecati aut nam beatae quo non deserunt consequatur.',
        'gambar': 'assets/images/banner1.png',
      },
      {
        'nama': 'Miss Zachary Will',
        'profesi': 'Beautician',
        'deskripsi': 'Occaecati aut nam beatae quo non deserunt consequatur.',
        'gambar': 'assets/images/banner1.png',
      },
      {
        'nama': 'Miss Zachary Will',
        'profesi': 'Beautician',
        'deskripsi': 'Occaecati aut nam beatae quo non deserunt consequatur.',
        'gambar': 'assets/images/banner1.png',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Judul section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "Recommended Workshops",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            Text("View All", style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
          ],
        ),
        const SizedBox(height: 16),

        // Grid workshop dengan padding bawah tambahan
        Padding(
          padding: const EdgeInsets.only(
            bottom: 50.0,
          ), // ✅ tambahkan ruang bawah
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: workshops.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final item = workshops[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Gambar dengan rating
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AspectRatio(
                          aspectRatio: 1.25,
                          child: Image.asset(
                            item['gambar']!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(106, 231, 221, 233), // Warna solid kembali
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.star, color: Color.fromARGB(255, 190, 146, 226), size: 14),
                              SizedBox(width: 2),
                              Text(
                                "4.9",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 29, 27, 27),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['nama']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    item['profesi']!,
                    style: const TextStyle(color: Colors.blue, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['deskripsi']!,
                    style: const TextStyle(color: Colors.black54, fontSize: 11),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple[200],
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Book Workshop",
                        style: TextStyle(fontSize: 12, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
