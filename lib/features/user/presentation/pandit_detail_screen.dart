import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../core/widgets/star_rating_widget.dart';
import '../../../core/widgets/add_review_dialog.dart';
import '../../../models/pandit.dart';
import '../../../services/review_service.dart';
import '../../../theme/app_theme.dart';

class PanditDetailScreen extends ConsumerStatefulWidget {
  final Pandit pandit;

  const PanditDetailScreen({super.key, required this.pandit});

  @override
  ConsumerState<PanditDetailScreen> createState() => _PanditDetailScreenState();
}

class _PanditDetailScreenState extends ConsumerState<PanditDetailScreen> {
  void _refreshReviews() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final slots = _buildDummySlots();
    final pandit = widget.pandit;
    final ratingSummary = ReviewService.getRatingSummary(pandit.id);
    final reviews = ReviewService.getReviewsForPandit(pandit.id);

    final double currentRating = ratingSummary['rating'] as double;
    final int currentCount = ratingSummary['count'] as int;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Pandit Profile'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 140,
                  width: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(36),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    pandit.photoAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) {
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.saffron, AppColors.deepRed],
                          ),
                        ),
                        child: const Icon(
                          Icons.self_improvement,
                          color: AppColors.textSecondary,
                          size: 56,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  pandit.name,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  pandit.tags.join(' • '),
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ⭐ RATING SUMMARY BADGE
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StarRatingWidget(rating: currentRating, starSize: 18),
                      const SizedBox(width: 8),
                      Text(
                        '$currentRating ($currentCount Devotee Reviews)',
                        style: const TextStyle(
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              _SectionCard(
                title: 'Contact',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.phone, size: 18, color: AppColors.saffron),
                        const SizedBox(width: 8),
                        Text(
                          pandit.phone,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              _SectionCard(
                title: 'Available Services & Dakshina Rates',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: pandit.services
                      .map(
                        (s) {
                          final dakshina = pandit.getDakshina(s);
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: AppColors.saffron.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.saffron.withValues(alpha: 0.4)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  s,
                                  style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.gold.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppColors.gold.withValues(alpha: 0.6)),
                                  ),
                                  child: Text(
                                    '₹${dakshina.toInt()}',
                                    style: const TextStyle(color: AppColors.gold, fontSize: 11.5, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                      .toList(),
                ),
              ),

              const SizedBox(height: 16),

              _SectionCard(
                title: 'Next Available Slots',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: slots
                      .map(
                        (s) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardDark.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.saffron.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Text(
                            s,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),

              const SizedBox(height: 16),

              // 💬 DEVOTEE REVIEWS SECTION
              _SectionCard(
                title: 'Devotee Reviews (${reviews.length})',
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Verified Reviews',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            AddReviewDialog.show(
                              context,
                              panditId: pandit.id,
                              panditName: pandit.name,
                              onReviewSubmitted: _refreshReviews,
                            );
                          },
                          icon: const Icon(Icons.rate_review, size: 16, color: AppColors.saffron),
                          label: const Text(
                            'Write Review',
                            style: TextStyle(color: AppColors.saffron, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (reviews.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'No reviews yet. Be the first devotee to leave a review!',
                          style: TextStyle(color: Colors.white38, fontSize: 12),
                        ),
                      )
                    else
                      ...reviews.map((rev) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    rev.userName,
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                  StarRatingWidget(rating: rev.rating, starSize: 14),
                                ],
                              ),
                              if (rev.pujaName != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  'Puja: ${rev.pujaName}',
                                  style: const TextStyle(color: AppColors.saffron, fontSize: 11, fontWeight: FontWeight.w500),
                                ),
                              ],
                              const SizedBox(height: 6),
                              Text(
                                rev.comment,
                                style: const TextStyle(color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        );
                      }),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.gold,
                        side: const BorderSide(color: AppColors.gold),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        context.push(
                          AppRoutes.chatDetail,
                          extra: {
                            'panditId': pandit.id,
                            'panditName': pandit.name,
                            'panditPhoto': pandit.photoAsset,
                            'serviceName': pandit.services.isNotEmpty ? pandit.services.first : 'General Inquiry',
                          },
                        );
                      },
                      icon: const Icon(Icons.chat_bubble_outline, size: 18),
                      label: const Text('Chat with Pandit Ji', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        context.push(
                          AppRoutes.bookAppointment,
                          extra: pandit,
                        );
                      },
                      child: const Text('Book Appointment'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

List<String> _buildDummySlots() {
  final now = DateTime.now();
  final day = now.add(const Duration(days: 1));
  final d = '${day.day}/${day.month}';
  return [
    '$d • 09:00 AM',
    '$d • 11:30 AM',
    '$d • 05:00 PM',
    '$d • 07:30 PM',
  ];
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
