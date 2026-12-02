import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../core/widgets/star_rating_widget.dart';
import '../../../services/pandit_service.dart';
import '../../../services/review_service.dart';
import '../../../theme/app_theme.dart';
import '../providers/user_providers.dart';

class PanditListScreen extends ConsumerStatefulWidget {
  const PanditListScreen({super.key});

  @override
  ConsumerState<PanditListScreen> createState() => _PanditListScreenState();
}

class _PanditListScreenState extends ConsumerState<PanditListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = ref.read(searchQueryProvider);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final panditsAsync = ref.watch(searchedPanditListProvider);
    final searchQuery = ref.watch(searchQueryProvider);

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
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(controller: nameController),

                    Column(
                      children: [
                        Image.asset(
                          selectedPhoto,
                          height: 150,
                          width: 150,
                          fit: BoxFit.cover,
                        ),

                        const SizedBox(height: 10),

                        DropdownButton<String>(
                          value: selectedPhoto,
                          items: const [
                            DropdownMenuItem(
                              value: 'assets/images/pandit1.JPG',
                              child: Text('pandit1'),
                            ),
                            DropdownMenuItem(
                              value: 'assets/images/pandit2.JPG',
                              child: Text('pandit2'),
                            ),
                            DropdownMenuItem(
                              value: 'assets/images/pandit3.JPG',
                              child: Text('pandit3'),
                            ),
                          ],
                          onChanged: (v) =>
                              setSheetState(() => selectedPhoto = v!),
                        ),
                      ],
                    ),

                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Save'),
                    )
                  ],
                ),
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
        appBar: AppBar(title: const Text('All Pandits')),
        body: Column(
          children: [
            /// SEARCH BAR AT TOP OF PANDIT LIST
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: TextField(
                controller: _searchController,
                onChanged: (val) {
                  ref.read(searchQueryProvider.notifier).state = val;
                },
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search by Pandit name or Puja...',
                  hintStyle: const TextStyle(color: Colors.white54, fontSize: 13),
                  prefixIcon: const Icon(Icons.search, color: AppColors.saffron),
                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.white70),
                          onPressed: () {
                            _searchController.clear();
                            ref.read(searchQueryProvider.notifier).state = '';
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.cardDark,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.saffron, width: 1.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.border.withValues(alpha: 0.6)),
                  ),
                ),
              ),
            ),

            Expanded(
              child: panditsAsync.when(
                data: (pandits) {
                  if (pandits.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off, size: 50, color: Colors.white38),
                          const SizedBox(height: 12),
                          Text(
                            'No Pandits found for "$searchQuery"',
                            style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: pandits.length,
                    itemBuilder: (_, i) {
                      final p = pandits[i];
                      final ratingSummary = ReviewService.getRatingSummary(p.id);

                      return Card(
                        color: AppColors.cardDark,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: AppColors.border.withValues(alpha: 0.4)),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              p.photoAsset,
                              width: 54,
                              height: 54,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 54,
                                height: 54,
                                color: AppColors.deepRed,
                                child: const Icon(Icons.person, color: Colors.white),
                              ),
                            ),
                          ),
                          title: Text(
                            p.name,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                p.services.join(' • '),
                                style: const TextStyle(color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  StarRatingWidget(rating: ratingSummary['rating'] as double, starSize: 13),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${ratingSummary['rating']} (${ratingSummary['count']})',
                                    style: const TextStyle(color: Colors.amber, fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.white54, size: 20),
                                onPressed: () => editPandit(p.id, p.name, p.photoAsset),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.saffron,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () => context.push(AppRoutes.panditDetail, extra: p),
                                child: const Text('Book', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, __) {
                  final defaultList = PanditService.defaultPandits;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: defaultList.length,
                    itemBuilder: (_, i) {
                      final p = defaultList[i];
                      final ratingSummary = ReviewService.getRatingSummary(p.id);

                      return Card(
                        color: AppColors.cardDark,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: AppColors.border.withValues(alpha: 0.4)),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              p.photoAsset,
                              width: 54,
                              height: 54,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 54,
                                height: 54,
                                color: AppColors.deepRed,
                                child: const Icon(Icons.person, color: Colors.white),
                              ),
                            ),
                          ),
                          title: Text(
                            p.name,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                p.services.join(' • '),
                                style: const TextStyle(color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  StarRatingWidget(rating: ratingSummary['rating'] as double, starSize: 13),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${ratingSummary['rating']} (${ratingSummary['count']})',
                                    style: const TextStyle(color: Colors.amber, fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.white54, size: 20),
                                onPressed: () => editPandit(p.id, p.name, p.photoAsset),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.saffron,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () => context.push(AppRoutes.panditDetail, extra: p),
                                child: const Text('Book', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
