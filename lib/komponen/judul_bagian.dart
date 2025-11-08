import 'package:flutter/material.dart';

class JudulBagian extends StatelessWidget {
  final String judul;
  final VoidCallback? onViewAll;

  const JudulBagian({
    super.key,
    required this.judul,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Label biru di kiri
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 3, 112, 202),
            
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            judul,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        GestureDetector(
          onTap: onViewAll,
          child: const Text(
            "View All",
            style: TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
              ),
          ),
        ),
      ],
    );
  }
}
