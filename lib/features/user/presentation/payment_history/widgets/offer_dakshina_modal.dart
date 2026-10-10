import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/services/pandit_service.dart';
import 'package:pujasetu1/services/payment_service.dart';
import 'package:pujasetu1/theme/app_theme.dart';
import 'package:pujasetu1/features/auth/providers/auth_providers.dart';
import 'package:pujasetu1/features/user/providers/user_providers.dart';

class OfferDakshinaModal extends ConsumerStatefulWidget {
  final VoidCallback onPaymentSuccess;

  const OfferDakshinaModal({super.key, required this.onPaymentSuccess});

  static void show(BuildContext context, {required VoidCallback onSuccess}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => OfferDakshinaModal(onPaymentSuccess: onSuccess),
    );
  }

  @override
  ConsumerState<OfferDakshinaModal> createState() => _OfferDakshinaModalState();
}

class _OfferDakshinaModalState extends ConsumerState<OfferDakshinaModal> {
  Pandit? _selectedPandit;
  String _selectedService = 'General Blessings / Dakshina';
  double _selectedAmount = 1100.0;
  bool _isCustomAmount = false;
  final _customAmountController = TextEditingController();
  String _selectedPaymentMethod = 'Google Pay (UPI)';
  bool _isProcessing = false;

  final List<double> _presetAmounts = [501, 1100, 2100, 5100];
  final List<String> _servicesList = [
    'General Blessings / Dakshina',
    'Griha Pravesh Puja',
    'Shri Satyanarayan Katha',
    'Vastu Shanti Puja',
    'Maha Mrityunjaya Jaap',
    'Navgrah Shanti Puja',
  ];

  final List<String> _paymentMethodsList = [
    'Google Pay (UPI)',
    'PhonePe (UPI)',
    'Paytm / BHIM',
    'Debit / Credit Card',
  ];

  @override
  void dispose() {
    _customAmountController.dispose();
    super.dispose();
  }

  Future<void> _submitDakshina() async {
    if (_selectedPandit == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a Pandit Ji')),
      );
      return;
    }

    double finalAmount = _selectedAmount;
    if (_isCustomAmount) {
      final parsed = double.tryParse(_customAmountController.text.trim());
      if (parsed == null || parsed <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Please enter a valid Dakshina amount')),
        );
        return;
      }
      finalAmount = parsed;
    }

    final user = ref.read(authControllerProvider).user;
    final userId = user?.id ?? '2';
    final userName = user?.name ?? 'Devotee';

    setState(() => _isProcessing = true);

    try {
      final payment = await PaymentService.processPayment(
        amount: finalAmount,
        paymentMethod: _selectedPaymentMethod,
        userId: userId,
        userName: userName,
        panditId: _selectedPandit!.id,
        panditName: _selectedPandit!.name,
        serviceName: _selectedService,
      );

      if (!mounted) return;

      setState(() => _isProcessing = false);
      Navigator.of(context).pop();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 4),
          content: Text(
            '🎉 Dakshina of ₹${payment.amount.toInt()} successfully offered to ${_selectedPandit!.name}!',
          ),
        ),
      );

      widget.onPaymentSuccess();
    } catch (e) {
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.redAccent,
            content: Text('Failed to process Dakshina: $e'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final panditsAsync = ref.watch(panditListProvider);
    final textTheme = Theme.of(context).textTheme;

    final List<Pandit> availablePandits = panditsAsync.when(
      data: (list) => list,
      error: (_, __) => PanditService.defaultPandits,
      loading: () => PanditService.defaultPandits,
    );

    if (_selectedPandit == null && availablePandits.isNotEmpty) {
      _selectedPandit = availablePandits.first;
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.volunteer_activism,
                    color: AppColors.saffron, size: 28),
                const SizedBox(width: 10),
                Text(
                  'Offer Digital Dakshina',
                  style: textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Select a Pandit & offer sacred Dakshina directly',
              style: textTheme.bodySmall?.copyWith(color: Colors.white70),
            ),
            const Divider(color: Colors.white12, height: 24),

            // 1. SELECT PANDIT DROPDOWN
            const Text(
              'Choose Pandit Ji:',
              style: TextStyle(
                  color: AppColors.saffron,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
            const SizedBox(height: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
                border:
                    Border.all(color: AppColors.saffron.withValues(alpha: 0.5)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Pandit>(
                  value: _selectedPandit,
                  isExpanded: true,
                  dropdownColor: AppColors.cardDark,
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: AppColors.saffron),
                  items: availablePandits.map((pandit) {
                    return DropdownMenuItem<Pandit>(
                      value: pandit,
                      child: Row(
                        children: [
                          const Icon(Icons.person,
                              color: AppColors.gold, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${pandit.name} (${pandit.services.isNotEmpty ? pandit.services.first : 'Vedic Pandit'})',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedPandit = val);
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 2. SELECT PURPOSE / SERVICE
            const Text(
              'Puja Service / Purpose:',
              style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
            const SizedBox(height: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white24),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedService,
                  isExpanded: true,
                  dropdownColor: AppColors.cardDark,
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: Colors.white54),
                  items: _servicesList.map((service) {
                    return DropdownMenuItem<String>(
                      value: service,
                      child: Text(
                        service,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedService = val);
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 3. SELECT DAKSHINA AMOUNT
            const Text(
              'Select Auspicious Dakshina Amount:',
              style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ..._presetAmounts.map((amt) {
                  final isSelected =
                      !_isCustomAmount && _selectedAmount == amt;
                  return ChoiceChip(
                    label: Text(
                      '₹${amt.toInt()}',
                      style: TextStyle(
                        color: isSelected ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: AppColors.gold,
                    backgroundColor: Colors.white10,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _isCustomAmount = false;
                          _selectedAmount = amt;
                        });
                      }
                    },
                  );
                }),
                ChoiceChip(
                  label: Text(
                    'Custom ₹',
                    style: TextStyle(
                      color: _isCustomAmount ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  selected: _isCustomAmount,
                  selectedColor: AppColors.gold,
                  backgroundColor: Colors.white10,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _isCustomAmount = true;
                      });
                    }
                  },
                ),
              ],
            ),

            if (_isCustomAmount) ...[
              const SizedBox(height: 10),
              TextField(
                controller: _customAmountController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Enter Custom Dakshina Amount (₹)',
                  labelStyle: const TextStyle(color: Colors.white54),
                  prefixText: '₹ ',
                  prefixStyle: const TextStyle(
                      color: AppColors.saffron, fontWeight: FontWeight.bold),
                  filled: true,
                  fillColor: Colors.black26,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],

            const SizedBox(height: 16),

            // 4. SELECT PAYMENT METHOD
            const Text(
              'Payment Method:',
              style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
            const SizedBox(height: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white24),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedPaymentMethod,
                  isExpanded: true,
                  dropdownColor: AppColors.cardDark,
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: Colors.white54),
                  items: _paymentMethodsList.map((method) {
                    return DropdownMenuItem<String>(
                      value: method,
                      child: Row(
                        children: [
                          const Icon(Icons.payment,
                              color: Colors.greenAccent, size: 18),
                          const SizedBox(width: 8),
                          Text(method,
                              style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedPaymentMethod = val);
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 24),

            // SUBMIT BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.saffron,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _isProcessing ? null : _submitDakshina,
                icon: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(
                  _isProcessing
                      ? 'Processing Payment...'
                      : 'Pay Dakshina Now (₹${_isCustomAmount ? (_customAmountController.text.isEmpty ? '0' : _customAmountController.text) : _selectedAmount.toInt()})',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
