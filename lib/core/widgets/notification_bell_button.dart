import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'profile_header_button.dart';

/// Legacy wrapper for NotificationBellButton that now renders ProfileHeaderButton
class NotificationBellButton extends ConsumerWidget {
  const NotificationBellButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const ProfileHeaderButton();
  }
}
