import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import '../../theme/app_theme.dart';

class SpiritualGradientBackground extends StatelessWidget {
  final Widget child;
  final bool showTempleImage;

  const SpiritualGradientBackground({
    super.key,
    required this.child,
    this.showTempleImage = true,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // ── Restored original warm maroon gradient ──
        // Soft UI Evolution: diagonal direction gives depth without jarring
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.backgroundDark, // #1A0F0A — deep maroon
                Color(0xFF2B140C),        // warm mid-dark
                Color(0xFF3A190D),        // slightly lighter base
              ],
              stops: [0.0, 0.55, 1.0],
            ),
          ),
        ),
        if (showTempleImage && !kIsWeb)
          ColorFiltered(
            colorFilter: const ColorFilter.mode(
              Colors.black45,
              BlendMode.darken,
            ),
            child: Image.asset(
              'assets/images/hindu_background.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                // Asset missing? Keep gradient only (no crash).
                return const SizedBox.shrink();
              },
            ),
          ),
        child,
      ],
    );
  }
}
