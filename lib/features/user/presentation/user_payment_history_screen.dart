import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../data/repositories/payment_repository.dart';
import '../../../models/payment.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';
import 'payment_history/widgets/offer_dakshina_modal.dart';
import 'payment_history/widgets/payment_receipt_modal.dart';
import 'payment_history/widgets/payment_summary_header.dart';
import 'payment_history/widgets/user_payment_tile.dart';

class UserPaymentHistoryScreen extends ConsumerStatefulWidget {
  const UserPaymentHistoryScreen({super.key});

  @override
  ConsumerState<UserPaymentHistoryScreen> createState() =>
      _UserPaymentHistoryScreenState();
}

class _UserPaymentHistoryScreenState
    extends ConsumerState<UserPaymentHistoryScreen> {
  bool _isLoading = true;
  List<DakshinaPayment> _payments = [];

  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  Future<void> _loadPayments() async {
    setState(() => _isLoading = true);
    final user = ref.read(authControllerProvider).user;
    final userId = user?.id ?? '2';

    final repo = ref.read(paymentRepositoryProvider);
    final result = await repo.getPaymentsForUser(userId);

    if (mounted) {
      setState(() {
        _payments = result.when(
          success: (list) => list,
          failure: (_) => [],
        );
        _isLoading = false;
      });
    }
  }

  double get _totalSpent {
    return _payments.fold(0.0, (sum, p) => sum + p.amount);
  }

  void _openOfferDakshinaModal(BuildContext context) {
    OfferDakshinaModal.show(context, onSuccess: _loadPayments);
  }

  void _showReceiptModal(BuildContext context, DakshinaPayment payment) {
    PaymentReceiptModal.show(context, payment);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Dakshina & Payment History'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _loadPayments,
              tooltip: 'Refresh History',
            ),
          ],
        ),
        body: _isLoading
            ? const Center(
                child: CircularProgressIndicator.adaptive(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.saffron),
                ),
              )
            : RefreshIndicator(
                color: AppColors.saffron,
                onRefresh: _loadPayments,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// SUMMARY & ACTION HEADER
                      PaymentSummaryHeader(
                        totalSpent: _totalSpent,
                        transactionCount: _payments.length,
                        onOfferDakshina: () =>
                            _openOfferDakshinaModal(context),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'Recent Transactions',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),

                      if (_payments.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: AppColors.cardDark.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.receipt_long_outlined,
                                size: 48,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No payment records found',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Your future Dakshina transactions will appear here securely.',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _payments.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final payment = _payments[index];
                            return UserPaymentTile(
                              payment: payment,
                              onTap: () =>
                                  _showReceiptModal(context, payment),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
