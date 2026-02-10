import 'package:flutter/material.dart';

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
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.backgroundDark,
                Color(0xFF2B140C),
                Color(0xFF3A190D),
              ],
            ),
          ),
        ),
        if (showTempleImage)
          ColorFiltered(
            colorFilter: const ColorFilter.mode(
              Colors.black45,
              BlendMode.darken,
            ),
            child: Image.asset('assets/images/hindu_background.jpg',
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

