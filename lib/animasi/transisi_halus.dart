import 'package:flutter/material.dart';

/// Kelas TransisiHalus membuat animasi perpindahan halaman
/// dengan efek fade (memudar) dan scale (zoom in halus).
class TransisiHalus extends PageRouteBuilder {
  final Widget halaman;

  TransisiHalus({required this.halaman})
      : super(
          transitionDuration: const Duration(milliseconds: 600),
          reverseTransitionDuration: const Duration(milliseconds: 400),
          pageBuilder: (context, animation, secondaryAnimation) => halaman,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final fadeAnimation =
                CurvedAnimation(parent: animation, curve: Curves.easeInOut);

            final scaleAnimation = Tween<double>(begin: 0.95, end: 1.0)
                .animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ));

            return FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(scale: scaleAnimation, child: child),
            );
          },
        );
}
