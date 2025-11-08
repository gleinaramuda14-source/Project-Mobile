import 'package:flutter/material.dart';
import 'tampilan/splash_tampilan.dart'; // ✅ ubah: import splash screen, bukan beranda

void main() {
  runApp(const AplikasiSaya());
}

class AplikasiSaya extends StatelessWidget {
  const AplikasiSaya({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commers',
      theme: ThemeData(fontFamily: 'Poppins'),
      home: const SplashTampilan(), // ✅ ubah: tampilkan splash screen dulu
    );
  }
}
