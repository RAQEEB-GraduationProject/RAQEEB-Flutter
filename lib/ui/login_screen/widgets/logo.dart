import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  static const String asset = 'assets/images/raqeeb_ribbon.png';

  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Align(
        alignment: const Alignment(0, -0.05),
        heightFactor: 0.36,
        child: Image.asset(
          'assets/images/splash_logo.png',
          width: 220,
          height: 220,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => const SizedBox(width: 160, height: 75),
        ),
      ),
    );
  }
}
