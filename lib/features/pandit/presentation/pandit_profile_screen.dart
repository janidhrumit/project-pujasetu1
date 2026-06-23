import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';

class PanditProfileScreen extends ConsumerStatefulWidget {
  const PanditProfileScreen({super.key});

  @override
  ConsumerState<PanditProfileScreen> createState() =>
      _PanditProfileScreenState();
}

class _PanditProfileScreenState extends ConsumerState<PanditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _aboutController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authControllerProvider).user;
    _nameController = TextEditingController(text: user?.name ?? 'Pandit Ji');
    _aboutController = TextEditingController(
      text:
          'Experienced Pandit Ji available for Puja, Kundali, Marriage, Vastu and more.',
    );
    _phoneController =
        TextEditingController(text: user?.phone ?? '+91 7861908681');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('My Profile'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.cardDark.withValues(alpha: 0.95),

              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [AppColors.saffron, AppColors.deepRed],
                      ),
                    ),
                    child: const Icon(
                      Icons.self_improvement,
                      color: AppColors.textSecondary,
                      size: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                  ),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _aboutController,
                  decoration: const InputDecoration(
                    labelText: 'About',
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 20),
                Text(
                  'Note: This profile is editable in UI only.\nChanges are not persisted beyond app runtime.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



