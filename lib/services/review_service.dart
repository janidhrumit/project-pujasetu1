import '../models/review.dart';

class ReviewService {
  static final Map<String, List<Review>> _reviewsDatabase = {
    'p1': [
      Review(
        id: 'r1',
        panditId: 'p1',
        userName: 'Ramesh Patel',
        rating: 5.0,
        comment: 'Pandit Yogeshbhai performed Satyanarayan Katha with pure devotion and explained all mantras clearly. Highly recommended!',
        dateTime: DateTime.now().subtract(const Duration(days: 5)),
        pujaName: 'Satyanarayan Katha',
      ),
      Review(
        id: 'r2',
        panditId: 'p1',
        userName: 'Priya Sharma',
        rating: 4.8,
        comment: 'Very punctual and brought all essential Samagri. House warming Griha Pravesh ritual went very smoothly.',
        dateTime: DateTime.now().subtract(const Duration(days: 12)),
        pujaName: 'Griha Pravesh',
      ),
      Review(
        id: 'r3',
        panditId: 'p1',
        userName: 'Amit Shah',
        rating: 5.0,
        comment: 'Excellent chanting of Vedic mantras during Rudrabhishek. Peaceful spiritual experience.',
        dateTime: DateTime.now().subtract(const Duration(days: 20)),
        pujaName: 'Rudrabhishek',
      ),
    ],
    'p2': [
      Review(
        id: 'r4',
        panditId: 'p2',
        userName: 'Sanjay Mehta',
        rating: 4.9,
        comment: 'Very knowledgeable Shastri ji. Performed Havan with great purity.',
        dateTime: DateTime.now().subtract(const Duration(days: 8)),
        pujaName: 'Havan / Yagna',
      ),
    ],
    'p3': [
      Review(
        id: 'r5',
        panditId: 'p3',
        userName: 'Neha Joshi',
        rating: 4.7,
        comment: 'Vastu Shanti puja was conducted meticulously. All family members felt deeply blessed.',
        dateTime: DateTime.now().subtract(const Duration(days: 15)),
        pujaName: 'Vastu Shanti',
      ),
    ],
  };

  /// Fetch all reviews for a specific Pandit
  static List<Review> getReviewsForPandit(String panditId) {
    return _reviewsDatabase[panditId] ?? [];
  }

  /// Add a new review and return updated list
  static List<Review> addReview({
    required String panditId,
    required String userName,
    required double rating,
    required String comment,
    String? pujaName,
  }) {
    final newReview = Review(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      panditId: panditId,
      userName: userName,
      rating: rating,
      comment: comment,
      dateTime: DateTime.now(),
      pujaName: pujaName,
    );

    _reviewsDatabase.putIfAbsent(panditId, () => []);
    _reviewsDatabase[panditId]!.insert(0, newReview);
    return _reviewsDatabase[panditId]!;
  }

  /// Get average rating & total review count for a Pandit
  static Map<String, dynamic> getRatingSummary(String panditId) {
    final reviews = _reviewsDatabase[panditId] ?? [];
    if (reviews.isEmpty) {
      return {'rating': 4.8, 'count': 12};
    }

    final double totalSum = reviews.fold(0.0, (sum, r) => sum + r.rating);
    final double avg = totalSum / reviews.length;
    return {
      'rating': double.parse(avg.toStringAsFixed(1)),
      'count': reviews.length,
    };
  }
}
