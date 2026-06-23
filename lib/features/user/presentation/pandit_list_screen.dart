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

    Future<void> editPandit(String id, String name, String photo) async {
      final nameController = TextEditingController(text: name);
      String selectedPhoto = photo;

      final result = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        builder: (_) {
          return StatefulBuilder(
            builder: (_, setSheetState) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: nameController),

                    DropdownButton<String>(
                      value: selectedPhoto,
                      items: const [
                        DropdownMenuItem(
                            value: 'assets/images/pandit1.png',
                            child: Text('pandit1')),
                        DropdownMenuItem(
                            value: 'assets/images/pandit2.png',
                            child: Text('pandit2')),
                      ],
                      onChanged: (v) =>
                          setSheetState(() => selectedPhoto = v!),
                    ),

                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Save'),
                    )
                  ],
                ),
              );
            },
          );
        },
      );

      if (result != true) return;

      await ref.read(panditServiceProvider).updatePanditDisplay(
        id: id,
        name: nameController.text,
        photoAsset: selectedPhoto,
      );

      ref.invalidate(panditListProvider);
    }

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Pandits')),
        body: panditsAsync.when(
          data: (pandits) => ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: pandits.length,
            itemBuilder: (_, i) {
              final p = pandits[i];

              return ListTile(
                leading: Image.asset(p.photoAsset, width: 50),
                title: Text(p.name),
                subtitle: Text(p.services.join(', ')),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () =>
                          editPandit(p.id, p.name, p.photoAsset),
                    ),
                    TextButton(
                      onPressed: () =>
                          context.push(AppRoutes.panditDetail, extra: p),
                      child: const Text('View'),
                    ),
                  ],
                ),
              );
            },
          ),
          loading: () =>
          const Center(child: CircularProgressIndicator()),
          error: (_, __) =>
          const Center(child: Text('Error loading')),
        ),
      ),
    );
  }
}
