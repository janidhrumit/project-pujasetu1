import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/pandit_distance_match.dart';
import '../../../services/location_service.dart';
import '../../../theme/app_theme.dart';
import '../providers/nearby_pandits_provider.dart';

class NearbyPanditsScreen extends ConsumerWidget {
  const NearbyPanditsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(nearbyPanditsProvider);
    final notifier = ref.read(nearbyPanditsProvider.notifier);

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Nearby Vedic Pandits'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          actions: [
            IconButton(
              icon: Icon(
                state.isMapView ? Icons.view_list_rounded : Icons.map_outlined,
                color: AppColors.saffron,
              ),
              tooltip: state.isMapView ? 'Switch to List' : 'Switch to Map',
              onPressed: () => notifier.toggleViewMode(),
            ),
            IconButton(
              icon: const Icon(Icons.my_location),
              tooltip: 'Refresh GPS Location',
              onPressed: () => notifier.detectLocationAndMatch(),
            ),
          ],
        ),
        body: Column(
          children: [
            /// 1. GPS ADDRESS & RADIUS CONTROLLER BAR
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.saffron.withValues(alpha: 0.4),
                  width: 1.2,
                ),
                boxShadow: AppShadows.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.redAccent, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          state.devoteeAddress,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (state.isLoading)
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.saffron,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text(
                        'Radius:',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [5.0, 10.0, 15.0, 25.0, 50.0].map((r) {
                              final isSelected = state.radiusKm == r;
                              return Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: ChoiceChip(
                                  label: Text('${r.toInt()} KM'),
                                  selected: isSelected,
                                  selectedColor: AppColors.saffron,
                                  backgroundColor: Colors.black26,
                                  labelStyle: TextStyle(
                                    color: isSelected ? Colors.black : Colors.white70,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  onSelected: (val) {
                                    if (val) notifier.setRadius(r);
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// 2. GPS ERROR / PERMISSION BANNERS (If any)
            if (state.accessStatus == LocationAccessStatus.serviceDisabled)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orangeAccent),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_off, color: Colors.orangeAccent, size: 20),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'GPS is disabled. Please enable device location for precise distance matching.',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    TextButton(
                      onPressed: () => notifier.detectLocationAndMatch(),
                      child: const Text('Retry', style: TextStyle(color: AppColors.saffron)),
                    ),
                  ],
                ),
              ),

            /// 3. MAIN CONTENT: LIST VIEW vs MAP VIEW
            Expanded(
              child: state.isMapView
                  ? _NearbyPanditsMapView(state: state)
                  : _NearbyPanditsListView(matches: state.matches),
            ),
          ],
        ),
      ),
    );
  }
}

class _NearbyPanditsListView extends StatelessWidget {
  final List<PanditDistanceMatch> matches;

  const _NearbyPanditsListView({required this.matches});

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_search_outlined, size: 64, color: AppColors.saffron),
              const SizedBox(height: 16),
              const Text(
                'No Pandits found in this radius.',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Try increasing the search radius using the chips above to discover verified Pandits in adjacent areas.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: matches.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final match = matches[index];
        return _PanditDistanceCard(match: match);
      },
    );
  }
}

class _PanditDistanceCard extends StatelessWidget {
  final PanditDistanceMatch match;

  const _PanditDistanceCard({required this.match});

  @override
  Widget build(BuildContext context) {
    final pandit = match.pandit;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: match.isWithinRadius
              ? AppColors.saffron.withValues(alpha: 0.5)
              : Colors.white12,
          width: 1.2,
        ),
        boxShadow: AppShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photo with Verified Badge
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      pandit.photoAsset,
                      width: 68,
                      height: 68,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 68,
                        height: 68,
                        color: Colors.black26,
                        child: const Icon(Icons.person, color: AppColors.saffron, size: 36),
                      ),
                    ),
                  ),
                  if (pandit.isVerified)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: AppColors.saffron,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check, size: 12, color: Colors.black),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            pandit.name,
                            style: textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.amber.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 14),
                              const SizedBox(width: 3),
                              Text(
                                pandit.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  color: Colors.amber,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Distance indicator & Travel time
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.near_me, color: Colors.greenAccent, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              '${match.formattedDistance} • ${match.formattedTravelTime}',
                              style: const TextStyle(
                                color: Colors.greenAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                        if (pandit.isAvailable)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              '🟢 Available Today',
                              style: TextStyle(color: Colors.greenAccent, fontSize: 10),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${pandit.experienceYears}+ years exp • ${pandit.languages.join(", ")}',
                      style: const TextStyle(color: Colors.white60, fontSize: 11.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Specialization Tags
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: pandit.services.take(3).map((s) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white12),
                ),
                child: Text(
                  s,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    context.push(AppRoutes.panditDetailParameterized.replaceFirst(':id', pandit.id));
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.saffron),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  child: const Text('View Profile'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    context.push(
                      AppRoutes.bookAppointmentParameterized.replaceFirst(':id', pandit.id),
                      extra: pandit,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.saffron,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  child: const Text('Book Now 🙏', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Visual Map/Radar view of nearby Pandits
class _NearbyPanditsMapView extends StatelessWidget {
  final NearbyPanditsState state;

  const _NearbyPanditsMapView({required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF151522),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.saffron.withValues(alpha: 0.4)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Concentric Distance Rings
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.saffron.withValues(alpha: 0.15)),
            ),
          ),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.saffron.withValues(alpha: 0.25)),
            ),
          ),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.saffron.withValues(alpha: 0.35)),
            ),
          ),

          // Devotee GPS Pin at center
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Colors.blueAccent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.blueAccent, blurRadius: 10, spreadRadius: 2),
                  ],
                ),
                child: const Icon(Icons.person_pin, color: Colors.white, size: 24),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('You (Devotee)', style: TextStyle(color: Colors.white, fontSize: 11)),
              ),
            ],
          ),

          // Nearby Pandit Pins scattered radially around devotee
          ...state.matches.take(4).map((match) {
            final p = match.pandit;
            final isP1 = p.id == 'p1';
            final isP2 = p.id == 'p2';
            final isP3 = p.id == 'p3';

            return Positioned(
              top: isP1 ? 60 : (isP2 ? 220 : (isP3 ? 100 : 180)),
              right: isP1 ? 50 : (isP2 ? 70 : (isP3 ? 220 : 140)),
              child: GestureDetector(
                onTap: () {
                  context.push(
                    AppRoutes.bookAppointmentParameterized.replaceFirst(':id', p.id),
                    extra: p,
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.saffron, width: 2),
                        boxShadow: AppShadows.md,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          p.photoAsset,
                          width: 38,
                          height: 38,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Text(
                        '${p.name.split(" ").first} (${match.formattedDistance})',
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          // Map Footer Notice
          Positioned(
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Showing ${state.matches.length} verified Pandits within ${state.radiusKm.toInt()} KM',
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
