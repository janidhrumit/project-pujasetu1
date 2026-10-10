import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class DakshinaPaymentWidget extends StatefulWidget {
  final Function(double amount, String method) onPaymentDetailsChanged;

  const DakshinaPaymentWidget({
    super.key,
    required this.onPaymentDetailsChanged,
  });

  @override
  State<DakshinaPaymentWidget> createState() => _DakshinaPaymentWidgetState();
}

class _DakshinaPaymentWidgetState extends State<DakshinaPaymentWidget> {
  double _selectedAmount = 1100.0;
  String _selectedMethod = 'Google Pay (UPI)';
  final TextEditingController _customAmountController = TextEditingController();
  bool _isCustom = false;

  final List<double> _presetAmounts = [501.0, 1100.0, 2100.0, 5100.0];
  final List<Map<String, String>> _methods = [
    {'name': 'Google Pay (UPI)', 'icon': '📲'},
    {'name': 'PhonePe (UPI)', 'icon': '🟣'},
    {'name': 'Paytm / BHIM', 'icon': '🔵'},
    {'name': 'Debit / Credit Card', 'icon': '💳'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onPaymentDetailsChanged(_selectedAmount, _selectedMethod);
    });
  }

  @override
  void dispose() {
    _customAmountController.dispose();
    super.dispose();
  }

  void _updateAmount(double amt, bool custom) {
    setState(() {
      _selectedAmount = amt;
      _isCustom = custom;
    });
    widget.onPaymentDetailsChanged(_selectedAmount, _selectedMethod);
  }

  void _updateMethod(String method) {
    setState(() {
      _selectedMethod = method;
    });
    widget.onPaymentDetailsChanged(_selectedAmount, _selectedMethod);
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
            children: const [
              Text('🙏 ', style: TextStyle(fontSize: 18)),
              Text(
                'Digital Dakshina & Booking Token',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Select Auspicious Token Amount:',
            style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 8),

          // Presets Grid
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ..._presetAmounts.map((amt) {
                final isSelected = !_isCustom && _selectedAmount == amt;
                return ChoiceChip(
                  label: Text('₹${amt.toInt()}'),
                  selected: isSelected,
                  selectedColor: AppColors.saffron,
                  backgroundColor: Colors.white.withValues(alpha: 0.08),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.saffron,
                    fontWeight: FontWeight.bold,
                  ),
                  onSelected: (selected) {
                    if (selected) _updateAmount(amt, false);
                  },
                );
              }),
              ChoiceChip(
                label: const Text('Custom ₹'),
                selected: _isCustom,
                selectedColor: AppColors.saffron,
                backgroundColor: Colors.white.withValues(alpha: 0.08),
                labelStyle: TextStyle(
                  color: _isCustom ? Colors.white : AppColors.saffron,
                  fontWeight: FontWeight.bold,
                ),
                onSelected: (selected) {
                  if (selected) {
                    _updateAmount(501.0, true);
                  }
                },
              ),
            ],
          ),

          if (_isCustom) ...[
            const SizedBox(height: 10),
            TextField(
              controller: _customAmountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Enter Custom Dakshina Amount (₹)',
                labelStyle: TextStyle(color: Colors.white70),
                prefixText: '₹ ',
                prefixStyle: TextStyle(color: AppColors.saffron, fontWeight: FontWeight.bold),
              ),
              onChanged: (val) {
                final parsed = double.tryParse(val);
                if (parsed != null && parsed > 0) {
                  _updateAmount(parsed, true);
                }
              },
            ),
          ],

          const SizedBox(height: 14),

          const Text(
            'Select Payment Method:',
            style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 8),

          // Payment Methods Row
          Column(
            children: _methods.map((m) {
              final isSelected = _selectedMethod == m['name'];
              return InkWell(
                onTap: () => _updateMethod(m['name']!),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.saffron.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected ? AppColors.saffron : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(m['icon']!, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          m['name']!,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.white70,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(Icons.check_circle, color: AppColors.saffron, size: 18),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
