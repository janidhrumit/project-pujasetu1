import 'package:flutter/material.dart';

class StarRatingWidget extends StatelessWidget {
  final double rating;
  final double starSize;
  final bool isInteractive;
  final Function(double newRating)? onRatingChanged;
  final Color starColor;

  const StarRatingWidget({
    super.key,
    required this.rating,
    this.starSize = 18.0,
    this.isInteractive = false,
    this.onRatingChanged,
    this.starColor = Colors.amber,
  });

  Widget _buildStar(BuildContext context, int index) {
    IconData icon;
    if (index >= rating) {
      icon = Icons.star_border;
    } else if (index > rating - 1 && index < rating) {
      icon = Icons.star_half;
    } else {
      icon = Icons.star;
    }

    Widget starWidget = Icon(
      icon,
      color: starColor,
      size: starSize,
    );

    if (isInteractive) {
      return InkWell(
        onTap: () {
          if (onRatingChanged != null) {
            onRatingChanged!(index + 1.0);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0),
          child: starWidget,
        ),
      );
    }

    return starWidget;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) => _buildStar(context, index)),
    );
  }
}
