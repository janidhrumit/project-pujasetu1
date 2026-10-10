class Review {
  final String id;
  final String panditId;
  final String userName;
  final double rating;
  final String comment;
  final DateTime dateTime;
  final String? pujaName;

  Review({
    required this.id,
    required this.panditId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.dateTime,
    this.pujaName,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'panditId': panditId,
      'userName': userName,
      'rating': rating,
      'comment': comment,
      'dateTime': dateTime.toIso8601String(),
      'pujaName': pujaName,
    };
  }

  factory Review.fromMap(Map<String, dynamic> map) {
    return Review(
      id: map['id'] ?? '',
      panditId: map['panditId'] ?? '',
      userName: map['userName'] ?? 'Devotee',
      rating: (map['rating'] as num?)?.toDouble() ?? 5.0,
      comment: map['comment'] ?? '',
      dateTime: map['dateTime'] != null ? DateTime.parse(map['dateTime']) : DateTime.now(),
      pujaName: map['pujaName'],
    );
  }
}
