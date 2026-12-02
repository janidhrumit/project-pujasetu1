import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/localization/app_translations.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/widgets/language_selector_dialog.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/panchang.dart';
import '../../../services/panchang_service.dart';
import '../../../theme/app_theme.dart';

class PanchangDetailScreen extends ConsumerStatefulWidget {
  const PanchangDetailScreen({super.key});

  @override
  ConsumerState<PanchangDetailScreen> createState() => _PanchangDetailScreenState();
}

class _PanchangDetailScreenState extends ConsumerState<PanchangDetailScreen> {
  DateTime _selectedDate = DateTime.now();
  late PanchangData _panchang;

  @override
  void initState() {
    super.initState();
    _panchang = PanchangService.getPanchangForDate(_selectedDate);
    _loadLivePanchang();
  }

  void _loadLivePanchang() {
    PanchangService.fetchPanchangFromApi(_selectedDate).then((data) {
      if (mounted) {
        setState(() {
          _panchang = data;
        });
      }
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _panchang = PanchangService.getPanchangForDate(picked);
      });
      _loadLivePanchang();
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentLang = ref.watch(localeProvider);
    final panchang = _panchang;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(AppTranslations.getText('dailyPanchangTitle', currentLang)),
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: AppTranslations.getText('selectLanguage', currentLang),
              icon: const Icon(Icons.language, color: AppColors.saffron),
              onPressed: () => LanguageSelectorDialog.show(context),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date Picker Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.cardDark.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.saffron.withValues(alpha: 0.4)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Icons.today, color: AppColors.saffron, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.calendar_month, size: 16, color: AppColors.saffron),
                      label: Text(
                        AppTranslations.getText('changeDate', currentLang),
                        style: const TextStyle(color: AppColors.saffron, fontSize: 12),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.saffron),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Panchang Key Metrics Grid
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardDark.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.saffron.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppTranslations.getText('panchangElements', currentLang),
                      style: const TextStyle(color: AppColors.saffron, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const Divider(color: Colors.white10, height: 16),
                    _buildPanchangRow(
                      AppTranslations.getText('masaLabel', currentLang),
                      AppTranslations.translatePanchangValue(panchang.masa, currentLang),
                      color: AppColors.gold,
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('tithiLabel', currentLang),
                      AppTranslations.translatePanchangValue(panchang.tithi, currentLang),
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('nakshatraLabel', currentLang),
                      AppTranslations.translatePanchangValue(panchang.nakshatra, currentLang),
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('yogaLabel', currentLang),
                      AppTranslations.translatePanchangValue(panchang.yoga, currentLang),
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('karanLabel', currentLang),
                      AppTranslations.translatePanchangValue(panchang.karan, currentLang),
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('sunriseLabel', currentLang),
                      panchang.sunrise,
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('sunsetLabel', currentLang),
                      panchang.sunset,
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('rahukaalLabel', currentLang),
                      panchang.rahukaal,
                      color: Colors.redAccent,
                    ),
                    _buildPanchangRow(
                      AppTranslations.getText('abhijitMuhuratLabel', currentLang),
                      AppTranslations.translatePanchangValue(panchang.abhijitMuhurat, currentLang),
                      color: Colors.greenAccent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Choghadiya Section Header
              Text(
                AppTranslations.getText('dayChoghadiyaTitle', currentLang),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),

              // Choghadiya Table List
              ...panchang.choghadiya.map((slot) => _buildChoghadiyaRow(slot, currentLang)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPanchangRow(String label, String value, {Color color = Colors.white}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Flexible(
            child: Text(
              value,
              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoghadiyaRow(ChoghadiyaSlot slot, String currentLang) {
    final isGood = slot.type == 'Good';
    final badgeColor = isGood ? Colors.greenAccent : Colors.redAccent;

    final translatedName = AppTranslations.translatePanchangValue(slot.name, currentLang);
    final translatedPlanet = AppTranslations.translatePanchangValue(slot.planet, currentLang);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    translatedName,
                    style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '($translatedPlanet)',
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            slot.timeRange,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

