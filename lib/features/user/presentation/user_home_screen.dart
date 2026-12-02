import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../core/widgets/daily_panchang_card.dart';
import '../../../core/widgets/left_app_bar_menu.dart';
import '../../../core/localization/app_translations.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../models/pandit.dart';
import '../../../services/pandit_service.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';
import '../../../core/widgets/profile_header_button.dart';
import '../providers/user_providers.dart';

class UserHomeScreen extends ConsumerStatefulWidget {
  const UserHomeScreen({super.key});

  @override
  ConsumerState<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends ConsumerState<UserHomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Sync text field with initial search query if any
    final query = ref.read(searchQueryProvider);
    _searchController.text = query;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onCategorySelected(String categoryName) {
    if (categoryName == 'Other Puja') {
      _showOtherPujaDialog();
      return;
    }
    setState(() {
      _searchController.text = categoryName;
    });
    ref.read(searchQueryProvider.notifier).state = categoryName;
  }

  void _showOtherPujaDialog() {
    final customController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              const Row(
                children: [
                  Icon(Icons.add_circle_outline, color: AppColors.saffron, size: 28),
                  SizedBox(width: 10),
                  Text(
                    'Request Other / Custom Puja',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Need a special ritual not listed in our app? You can specify your custom Puja name and book ANY Pandit from our list to perform it!',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: customController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Custom Puja / Ritual Name',
                  hintText: 'e.g. Annaprashan, Gayatri Jaap, Shanti Path...',
                  hintStyle: const TextStyle(color: Colors.white38, fontSize: 12.5),
                  prefixIcon: const Icon(Icons.edit_note, color: AppColors.saffron),
                  filled: true,
                  fillColor: Colors.black26,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.saffron),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.saffron,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.push(AppRoutes.panditList);
                  },
                  icon: const Icon(Icons.people_alt, color: Colors.white),
                  label: const Text(
                    'Browse All Pandits to Book',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
        );
      },
    );
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
    });
    ref.read(searchQueryProvider.notifier).state = '';
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).user;
    final textTheme = Theme.of(context).textTheme;
    final currentLang = ref.watch(localeProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final searchedPanditsAsync = ref.watch(searchedPanditListProvider);
    final allPanditsAsync = ref.watch(panditListProvider);

    final isSearching = searchQuery.trim().isNotEmpty;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: const Padding(
            padding: EdgeInsets.only(left: 8),
            child: LeftAppBarMenu(isPandit: false),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 36,
                width: 36,
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/app_logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(AppTranslations.getText('appName', currentLang)),
            ],
          ),
          actions: const [
            ProfileHeaderButton(),
            SizedBox(width: 4),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// GREETING
              Text(
                '${AppTranslations.getText('greeting', currentLang)} ${user?.name.split(' ').first ?? 'Devotee'}',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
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

              /// SEARCH INPUT FIELD
              TextField(
                controller: _searchController,
                onChanged: (val) {
                  ref.read(searchQueryProvider.notifier).state = val;
                },
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search Pandit name or Puja (e.g. Navchandi, Satyanarayan, Grah Shanti)...',
                  hintStyle: const TextStyle(color: Colors.white54, fontSize: 13),
                  prefixIcon: const Icon(Icons.search, color: AppColors.saffron),
                  suffixIcon: isSearching
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.white70),
                          onPressed: _clearSearch,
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
              const SizedBox(height: 20),

              /// LIVE SEARCH RESULTS SECTION (WHEN SEARCHING)
              if (isSearching) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Search Results for "$searchQuery"',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.saffron,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _clearSearch,
                      icon: const Icon(Icons.close, size: 16, color: Colors.white70),
                      label: const Text('Clear', style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                searchedPanditsAsync.when(
                  data: (pandits) {
                    if (pandits.isEmpty) {
                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.cardDark.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.search_off, size: 48, color: Colors.white38),
                            const SizedBox(height: 12),
                            Text(
                              'No Pandits found for "$searchQuery"',
                              style: textTheme.bodyLarge?.copyWith(
                                color: Colors.white70,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try searching for a different Pandit name or Puja ritual (e.g. Satyanarayan, Vastu, Griha Pravesh).',
                              style: textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }

                    return Column(
                      children: pandits.map((p) {
                        return _SearchResultPanditCard(
                          pandit: p,
                          onTap: () => context.push(
                            AppRoutes.panditDetail,
                            extra: p,
                          ),
                        );
                      }).toList(),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator.adaptive()),
                  error: (e, st) => Text(
                    'Failed to load search results',
                    style: textTheme.bodyMedium?.copyWith(color: Colors.redAccent),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              /// NORMAL DASHBOARD CONTENT (PANCHANG & CATEGORIES)
              const DailyPanchangCard(),
              const SizedBox(height: 20),

              /// ADVANCED FEATURE ACTION CARDS: NEARBY PANDITS & SAMAGRI KITS
              GestureDetector(
                onTap: () => context.push(AppRoutes.nearbyPandits),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2A150D), Color(0xFF1E0E08)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.saffron.withValues(alpha: 0.5)),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.saffron.withValues(alpha: 0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.saffron.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.near_me_rounded, color: AppColors.saffron, size: 24),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nearby Vedic Pandits',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Dynamic GPS Distance Matching (15 KM Radius)',
                              style: TextStyle(
                                color: AppColors.gold,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, color: AppColors.saffron, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.local_fire_department_rounded, color: AppColors.saffron, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        'Explore Pujas & Rituals',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.saffron.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.saffron.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Swipe',
                          style: TextStyle(
                            color: AppColors.saffron,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 3),
                        Icon(Icons.arrow_forward_rounded, color: AppColors.saffron, size: 12),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _CategoryRow(
                selectedCategory: searchQuery,
                onCategoryTap: _onCategorySelected,
              ),
              const SizedBox(height: 24),

              /// FEATURED PANDITS SECTION
              if (!isSearching) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Featured Pandits',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.push(AppRoutes.panditList),
                      child: const Text('View All'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                allPanditsAsync.when(
                  data: (pandits) {
                    final displayPandits = pandits.isEmpty ? PanditService.defaultPandits : pandits;
                    return Column(
                      children: displayPandits.take(3).map((p) {
                        return _PanditCard(
                          pandit: p,
                          onTap: () => context.push(
                            AppRoutes.panditDetail,
                            extra: p,
                          ),
                        );
                      }).toList(),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator.adaptive()),
                  error: (e, st) => Column(
                    children: PanditService.defaultPandits.take(3).map((p) {
                      return _PanditCard(
                        pandit: p,
                        onTap: () => context.push(
                          AppRoutes.panditDetail,
                          extra: p,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryRow extends StatefulWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategoryTap;

  const _CategoryRow({
    required this.selectedCategory,
    required this.onCategoryTap,
  });

  @override
  State<_CategoryRow> createState() => _CategoryRowState();
}

class _CategoryRowState extends State<_CategoryRow> {
  final ScrollController _scrollController = ScrollController();
  int _activeDotIndex = 0;
  bool _canScrollRight = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;

    const dotCount = 5;
    final progress = (maxScroll > 0) ? (currentScroll / maxScroll) : 0.0;
    final calculatedDot = (progress * (dotCount - 1)).round().clamp(0, dotCount - 1);

    final showRightArrow = currentScroll < maxScroll - 15;

    if (calculatedDot != _activeDotIndex || showRightArrow != _canScrollRight) {
      setState(() {
        _activeDotIndex = calculatedDot;
        _canScrollRight = showRightArrow;
      });
    }
  }

  void _scrollToNextChunk() {
    if (!_scrollController.hasClients) return;
    final target = _scrollController.offset + 220;
    _scrollController.animateTo(
      target.clamp(0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'label': 'Other Puja', 'icon': Icons.add_circle_outline},
      {'label': 'Randal Ma Puja', 'icon': Icons.brightness_7_outlined},
      {'label': 'Shraddha Kary', 'icon': Icons.spa_outlined},
      {'label': 'Janoi Sanskar', 'icon': Icons.brightness_5_outlined},
      {'label': 'Mantra Jaap', 'icon': Icons.record_voice_over_outlined},
      {'label': 'Murti Pratishtha', 'icon': Icons.temple_hindu_outlined},
      {'label': 'Pitru Kary', 'icon': Icons.nature_people_outlined},
      {'label': 'Janmakshar Dosh', 'icon': Icons.auto_awesome_outlined},
      {'label': 'Navchandi Yagna', 'icon': Icons.local_fire_department_outlined},
      {'label': 'Satyanarayan Katha', 'icon': Icons.menu_book_outlined},
      {'label': 'Grah Shanti', 'icon': Icons.stars_outlined},
      {'label': 'Narayanbali', 'icon': Icons.self_improvement_outlined},
      {'label': 'Panchbali', 'icon': Icons.volunteer_activism_outlined},
      {'label': 'Rudrabhishek', 'icon': Icons.water_drop_outlined},
      {'label': 'Vastu Shanti', 'icon': Icons.energy_savings_leaf_outlined},
      {'label': 'Griha Pravesh', 'icon': Icons.home_outlined},
      {'label': 'Kundali', 'icon': Icons.auto_graph_outlined},
      {'label': 'Marriage', 'icon': Icons.favorite_outline},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            SizedBox(
              height: 108,
              child: ListView.separated(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(right: 32),
                itemBuilder: (_, index) {
                  final cat = categories[index];
                  final label = cat['label'] as String;
                  final isSelected = widget.selectedCategory.toLowerCase() == label.toLowerCase();
                  final isOtherPuja = label == 'Other Puja';

                  return InkWell(
                    onTap: () => widget.onCategoryTap(label),
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 108,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.saffron
                            : isOtherPuja
                                ? AppColors.saffron.withValues(alpha: 0.15)
                                : AppColors.cardDark,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? Colors.amberAccent
                              : isOtherPuja
                                  ? AppColors.saffron
                                  : AppColors.border.withValues(alpha: 0.6),
                          width: (isSelected || isOtherPuja) ? 1.5 : 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.saffron.withValues(alpha: isSelected || isOtherPuja ? 0.3 : 0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            cat['icon'] as IconData,
                            color: isSelected
                                ? Colors.white
                                : isOtherPuja
                                    ? AppColors.saffron
                                    : AppColors.secondary,
                            size: 22,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            label,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: isSelected ? Colors.white : AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 11,
                                  height: 1.2,
                                ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemCount: categories.length,
              ),
            ),

            /// SUBTLE RIGHT ARROW CHEVRON (›) SCROLL AFFORDANCE
            if (_canScrollRight)
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: GestureDetector(
                  onTap: _scrollToNextChunk,
                  child: Container(
                    width: 38,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: [
                          AppColors.cardDark.withValues(alpha: 0.95),
                          AppColors.cardDark.withValues(alpha: 0.65),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.saffron,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 10),

        /// PAGINATION INDICATOR DOTS (• • ○ ○ ○)
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(5, (dotIdx) {
              final isActive = _activeDotIndex == dotIdx;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                height: 5,
                width: isActive ? 18 : 5,
                decoration: BoxDecoration(
                  color: isActive ? AppColors.saffron : Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _SearchResultPanditCard extends StatelessWidget {
  final Pandit pandit;
  final VoidCallback onTap;

  const _SearchResultPanditCard({
    required this.pandit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.saffron.withValues(alpha: 0.5),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  pandit.photoAsset,
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 60,
                    width: 60,
                    color: AppColors.deepRed,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pandit.name,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pandit.bio,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          /// SERVICES CHIPS
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: pandit.services.map((s) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.saffron.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.saffron.withValues(alpha: 0.4)),
                ),
                child: Text(
                  s,
                  style: const TextStyle(
                    color: AppColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 14),

          /// BOOK NOW BUTTON
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.saffron,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onTap,
              icon: const Icon(Icons.calendar_today, size: 16),
              label: const Text('Book Appointment / View Details', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

class _PanditCard extends StatelessWidget {
  final Pandit pandit;
  final VoidCallback onTap;

  const _PanditCard({
    required this.pandit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tag = pandit.tags.isNotEmpty ? pandit.tags.first : 'Experienced';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border.withValues(alpha: 0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.saffron.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              pandit.photoAsset,
              height: 56,
              width: 56,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [AppColors.deepMaroon, AppColors.deepRed],
                  ),
                ),
                child: const Icon(Icons.self_improvement, color: Colors.white70),
              ),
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
                    color: AppColors.textPrimary,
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
