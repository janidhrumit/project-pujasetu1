import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class PujaSamagriRadioWidget extends StatefulWidget {
  final String serviceName;
  final String initialValue;
  final ValueChanged<String> onChanged;

  const PujaSamagriRadioWidget({
    super.key,
    required this.serviceName,
    this.initialValue = 'Yajman will bring Puja Samagri',
    required this.onChanged,
  });

  @override
  State<PujaSamagriRadioWidget> createState() => _PujaSamagriRadioWidgetState();
}

class _PujaSamagriRadioWidgetState extends State<PujaSamagriRadioWidget> {
  late String _selectedOption;

  static const String optionYajman = 'Yajman will bring Puja Samagri';
  static const String optionPandit = 'Panditji will bring Puja Samagri';

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.initialValue;
  }

  @override
  void didUpdateWidget(covariant PujaSamagriRadioWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      setState(() {
        _selectedOption = widget.initialValue;
      });
    }
  }

  void _selectOption(String value) {
    setState(() {
      _selectedOption = value;
    });
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.saffron.withValues(alpha: 0.4), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.inventory_2_outlined, color: AppColors.saffron, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Puja Samagri Responsibility (${widget.serviceName})',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Who will arrange the Puja Samagri (Ritual Items)?',
            style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 14),

          // Option 1: Yajman brings Samagri
          _buildRadioCard(
            title: '1. Yajman will bring Puja Samagri',
            subtitle: 'Devotee / Yajman brings all necessary materials for the puja.',
            value: optionYajman,
            icon: Icons.person_outline,
          ),

          const SizedBox(height: 10),

          // Option 2: Panditji brings Samagri
          _buildRadioCard(
            title: '2. Panditji will bring Puja Samagri',
            subtitle: 'Panditji brings pure & authentic ritual samagri.',
            value: optionPandit,
            icon: Icons.self_improvement,
          ),
        ],
      ),
    );
  }

  Widget _buildRadioCard({
    required String title,
    required String subtitle,
    required String value,
    required IconData icon,
  }) {
    final isSelected = _selectedOption == value;

    return InkWell(
      onTap: () => _selectOption(value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.saffron.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.saffron : Colors.white12,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? AppColors.saffron : Colors.white38,
              size: 22,
            ),
            const SizedBox(width: 10),
            Icon(icon, color: isSelected ? AppColors.saffron : Colors.white54, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
