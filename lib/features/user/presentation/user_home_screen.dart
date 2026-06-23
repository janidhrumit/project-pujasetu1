import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/user_providers.dart';

class UserHomeScreen extends ConsumerWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    final textTheme = Theme.of(context).textTheme;
    final panditsAsync = ref.watch(panditListProvider);

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('PujaSetu'),
          actions: [
            IconButton(
              icon: const Icon(Icons.event_note_outlined),
              onPressed: () => context.push(AppRoutes.myBookings),
            ),
            IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () => context.push(AppRoutes.userProfile),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Namaste ${user?.name.split(' ').first ?? 'Devotee'} 🙏',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'What would you like to book today?',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search Puja, Pandit, Vastu...',
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Categories',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              const _CategoryRow(),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Pandits',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.push(AppRoutes.panditList),
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              panditsAsync.when(
                data: (pandits) {
                  if (pandits.isEmpty) {
                    return Text(
                      'No Pandits available right now.',
                      style: textTheme.bodyMedium,
                    );
                  }
                  return Column(
                    children: pandits.take(3).map((p) {
                      return _PanditCard(
                        name: p.name,
                        tag: p.tags.isNotEmpty ? p.tags.first : 'Experienced',
                        onTap: () => context.push(
                          AppRoutes.panditDetail,
                          extra: p,
                        ),
                      );
                    }).toList(),
                  );
                },
                loading: () =>
                    const Center(child: CircularProgressIndicator.adaptive()),
                error: (e, st) => Text(
                  'Failed to load Pandits',
                  style:
                      textTheme.bodyMedium?.copyWith(color: Colors.redAccent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow();

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'label': 'Puja', 'icon': Icons.local_fire_department_outlined},
      {'label': 'Kundali', 'icon': Icons.auto_graph_outlined},
      {'label': 'Marriage', 'icon': Icons.favorite_outline},
      {'label': 'Griha Pravesh', 'icon': Icons.home_outlined},
      {'label': 'Vastu', 'icon': Icons.energy_savings_leaf_outlined},
    ];
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final cat = categories[index];
          return Container(
            width: 100,
            decoration: BoxDecoration(
              color: AppColors.cardDark.withOpacity(0.9),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  cat['icon'] as IconData,
                  color: AppColors.saffron,
                ),
                const SizedBox(height: 8),
                Text(
                  cat['label'] as String,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: categories.length,
      ),
    );
  }
}

class _PanditCard extends StatelessWidget {
  final String name;
  final String tag;
  final VoidCallback onTap;

  const _PanditCard({
    required this.name,
    required this.tag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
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
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [AppColors.saffron, AppColors.deepRed],
              ),
            ),
            child: const Icon(
              Icons.self_improvement,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tag,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onTap,
            child: const Text('View Profile'),
          ),
        ],
      ),
    );
  }
}



