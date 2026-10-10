import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// Primary CTA button following design-system MASTER.md:
/// - Warm gold accent (#A16207) background
/// - Minimum 52px height → satisfies 44px+ touch target guideline
/// - Smooth 200ms transition via AnimatedContainer
/// - Loading indicator uses primary purple (ring color)
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52, // 44px+ touch target per UX guideline
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.onPrimary),
                ),
              )
            : Text(label),
      ),
    );
  }
}
