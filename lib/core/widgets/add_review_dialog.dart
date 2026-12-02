import 'package:flutter/material.dart';
import '../../services/review_service.dart';
import '../../theme/app_theme.dart';
import 'star_rating_widget.dart';

class AddReviewDialog extends StatefulWidget {
  final String panditId;
  final String panditName;
  final String? pujaName;
  final Function()? onReviewSubmitted;

  const AddReviewDialog({
    super.key,
    required this.panditId,
    required this.panditName,
    this.pujaName,
    this.onReviewSubmitted,
  });

  static void show(BuildContext context, {required String panditId, required String panditName, String? pujaName, Function()? onReviewSubmitted}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: AddReviewDialog(
          panditId: panditId,
          panditName: panditName,
          pujaName: pujaName,
          onReviewSubmitted: onReviewSubmitted,
        ),
      ),
    );
  }

  @override
  State<AddReviewDialog> createState() => _AddReviewDialogState();
}

class _AddReviewDialogState extends State<AddReviewDialog> {
  double _selectedRating = 5.0;
  final TextEditingController _nameController = TextEditingController(text: 'Devotee');
  final TextEditingController _commentController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (_commentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a review comment')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    ReviewService.addReview(
      panditId: widget.panditId,
      userName: _nameController.text.trim().isEmpty ? 'Devotee' : _nameController.text.trim(),
      rating: _selectedRating,
      comment: _commentController.text.trim(),
      pujaName: widget.pujaName,
    );

    setState(() => _isSubmitting = false);
    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 Thank you! Your review has been published.'),
        backgroundColor: Colors.green,
      ),
    );

    if (widget.onReviewSubmitted != null) {
      widget.onReviewSubmitted!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E2E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
          const SizedBox(height: 14),

          Row(
            children: [
              const Icon(Icons.rate_review_outlined, color: AppColors.saffron, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Rate & Review ${widget.panditName}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Star Selector Header
          Center(
            child: Column(
              children: [
                StarRatingWidget(
                  rating: _selectedRating,
                  starSize: 36,
                  isInteractive: true,
                  onRatingChanged: (r) => setState(() => _selectedRating = r),
                ),
                const SizedBox(height: 6),
                Text(
                  '${_selectedRating.toInt()} / 5 Stars',
                  style: const TextStyle(color: AppColors.saffron, fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Name Input
          TextFormField(
            controller: _nameController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'Your Name',
              labelStyle: const TextStyle(color: Colors.white70),
              prefixIcon: const Icon(Icons.person_outline, color: AppColors.saffron),
              filled: true,
              fillColor: Colors.black26,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),

          const SizedBox(height: 12),

          // Comment Input
          TextFormField(
            controller: _commentController,
            maxLines: 3,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'Write your experience',
              hintText: 'Describe Pandit Ji\'s punctuality, mantra chanting, & guidance...',
              hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
              labelStyle: const TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.black26,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),

          const SizedBox(height: 20),

          // Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitReview,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.saffron,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text(
                      'Submit Review',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
            ),
          ),
        ],
      ),
    ),
  );
  }
}
