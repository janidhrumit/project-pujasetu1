import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../theme/app_theme.dart';
import '../providers/user_providers.dart';

class PanditListScreen extends ConsumerWidget {
  const PanditListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final panditsAsync = ref.watch(panditListProvider);
    final textTheme = Theme.of(context).textTheme;

    Future<void> editPandit(String panditId, String currentName) async {
      final nameController = TextEditingController(text: currentName);
      String selectedPhoto = 'assets/images/pandit1.png';

      final result = await showModalBottomSheet<bool>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (context) {
          return Container(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.cardDark.withOpacity(0.98),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: StatefulBuilder(
              builder: (context, setSheetState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Edit Pandit',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Pandit Name',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: selectedPhoto,
                      decoration: const InputDecoration(
                        labelText: 'Profile Photo (dummy)',
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'assets/images/pandit1.png',
                          child: Text('pandit1.png'),
                        ),
                        DropdownMenuItem(
                          value: 'assets/images/pandit2.png',
                          child: Text('pandit2.png'),
                        ),
                        DropdownMenuItem(
                          value: 'assets/images/pandit3.png',
                          child: Text('pandit3.png'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) return;
                        setSheetState(() => selectedPhoto = value);
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Save'),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          );
        },
      );

      if (result != true) return;

      await ref.read(panditServiceProvider).updatePanditDisplay(
            id: panditId,
            name: nameController.text.trim().isEmpty
                ? currentName
                : nameController.text.trim(),
            photoAsset: selectedPhoto,
          );
      ref.invalidate(panditListProvider);
    }

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Pandits'),
        ),
        body: panditsAsync.when(
          data: (pandits) {
            return ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: pandits.length,
              itemBuilder: (_, index) {
                final pandit = pandits[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.cardDark.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 14,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          pandit.photoAsset,
                          height: 64,
                          width: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return Container(
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: const LinearGradient(
                                  colors: [AppColors.saffron, AppColors.deepRed],
                                ),
                              ),
                              child: const Icon(
                                Icons.self_improvement,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pandit.name,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              pandit.services.join(' • '),
                              style: textTheme.bodySmall?.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Edit',
                        onPressed: () => editPandit(pandit.id, pandit.name),
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: Colors.white70,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push(
                          AppRoutes.panditDetail,
                          extra: pandit,
                        ),
                        child: const Text('View Profile'),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          loading: () =>
              const Center(child: CircularProgressIndicator.adaptive()),
          error: (e, st) => Center(
            child: Text(
              'Failed to load Pandits',
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.redAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

