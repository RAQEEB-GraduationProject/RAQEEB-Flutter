import 'package:flutter/material.dart';

/// RAQEEB logo (wordmark + ribbon + tagline) shown at the top of the login.
class Logo extends StatelessWidget {
  static const String asset = 'assets/images/raqeeb_ribbon.png';

  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: 120,
      fit: BoxFit.contain,
      // Keeps the screen usable if the asset is missing.
      errorBuilder: (_, _, _) => const SizedBox(width: 170, height: 100),
    );
  }
}
