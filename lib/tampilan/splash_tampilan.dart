import 'dart:async';
import 'package:flutter/material.dart';
import 'beranda_tampilan.dart';

class SplashTampilan extends StatefulWidget {
  const SplashTampilan({super.key});

  @override
  State<SplashTampilan> createState() => _SplashTampilanState();
}

class _SplashTampilanState extends State<SplashTampilan> {
  @override
  void initState() {
    super.initState();
    // 🔹 Setelah 4 detik, pindah ke halaman Beranda
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BerandaTampilan()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.shopping_bag, color: Colors.white, size: 80),
            SizedBox(height: 20),
            Text(
              "E-Commers App",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
