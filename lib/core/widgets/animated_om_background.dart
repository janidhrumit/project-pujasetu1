import 'dart:math';

import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

class AnimatedOmBackground extends StatefulWidget {
  final bool isActive;

  const AnimatedOmBackground({super.key, required this.isActive});

  @override
  State<AnimatedOmBackground> createState() => _AnimatedOmBackgroundState();
}

class _AnimatedOmBackgroundState extends State<AnimatedOmBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void didUpdateWidget(covariant AnimatedOmBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isActive) return const SizedBox.shrink();

    return IgnorePointer(
      ignoring: true,
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final scale = 0.8 + (sin(_controller.value * pi) * 0.3);
            final opacity = (1 - _controller.value).clamp(0.0, 1.0);

            return Opacity(
              opacity: opacity,
              child: Transform.scale(
                scale: scale,
                child: Container(
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.saffron.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Text(
                    'ॐ',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.gold.withValues(alpha: 0.9),
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

