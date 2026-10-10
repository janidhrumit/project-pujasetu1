import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_routes.dart';
import '../../models/panchang.dart';
import '../../services/panchang_service.dart';
import '../../theme/app_theme.dart';
import '../localization/app_translations.dart';
import '../localization/locale_provider.dart';

class DailyPanchangCard extends ConsumerStatefulWidget {
  const DailyPanchangCard({super.key});

  @override
  ConsumerState<DailyPanchangCard> createState() => _DailyPanchangCardState();
}

class _DailyPanchangCardState extends ConsumerState<DailyPanchangCard> {
  late PanchangData _panchang;

  @override
  void initState() {
    super.initState();
    _panchang = PanchangService.getPanchangForDate(DateTime.now());
    _loadLivePanchang();
  }

  void _loadLivePanchang() {
    PanchangService.fetchPanchangFromApi(DateTime.now()).then((data) {
      if (mounted) {
        setState(() {
          _panchang = data;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentLang = ref.watch(localeProvider);

    final masaStr = AppTranslations.translatePanchangValue(_panchang.masa, currentLang);
    final tithiStr = AppTranslations.translatePanchangValue(_panchang.tithi, currentLang);
    final nakshatraStr = AppTranslations.translatePanchangValue(_panchang.nakshatra, currentLang);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // Restored: original cardDark + saffron border — the spiritual identity
        color: AppColors.cardDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.saffron.withValues(alpha: 0.40),
          width: 1.2,
        ),
        // Soft UI Evolution: improved shadows (warm saffron glow instead of plain black)
        boxShadow: AppShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Text('🕉️ ', style: TextStyle(fontSize: 18)),
                    Expanded(
                      child: Text(
                        AppTranslations.getText('dailyPanchang', currentLang),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => context.push(AppRoutes.panchang),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.saffron.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.saffron.withValues(alpha: 0.50),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Full View',
                        style: TextStyle(
                          color: AppColors.saffron,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(Icons.chevron_right, size: 14, color: AppColors.saffron),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Grid Info Row 1: Masa & Tithi
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  icon: Icons.wb_twilight_outlined,
                  label: AppTranslations.getText('masaLabel', currentLang),
                  value: masaStr,
                  valueColor: AppColors.gold,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInfoItem(
                  icon: Icons.calendar_today_outlined,
                  label: AppTranslations.getText('tithiLabel', currentLang),
                  value: tithiStr,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Grid Info Row 2: Nakshatra & Sunrise/Sunset
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  icon: Icons.stars_outlined,
                  label: AppTranslations.getText('nakshatraLabel', currentLang),
                  value: nakshatraStr,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInfoItem(
                  icon: Icons.wb_sunny_outlined,
                  label: '${AppTranslations.getText('sunriseLabel', currentLang)} / ${AppTranslations.getText('sunsetLabel', currentLang)}',
                  value: '${_panchang.sunrise} • ${_panchang.sunset}',
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Grid Info Row 3: Abhijit Muhurat
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  icon: Icons.check_circle_outline,
                  label: AppTranslations.getText('abhijitMuhuratLabel', currentLang),
                  value: AppTranslations.translatePanchangValue(_panchang.abhijitMuhurat, currentLang),
                  valueColor: Colors.greenAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
    Color valueColor = AppColors.textPrimary,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        // Soft UI Evolution: subtle inner surface instead of pure transparent
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 13, color: AppColors.saffron),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
