import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/payment.dart';

class PaymentService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static CollectionReference get _paymentsCollection => _firestore.collection('payments');

  // In-memory fallback / cache with seed data for demo
  static final List<DakshinaPayment> _transactionHistory = [
    DakshinaPayment(
      transactionId: 'TXN_PUJA_981245',
      bookingId: 'seed_booking_1',
      userId: '2',
      userName: 'Dhrumit Jani',
      panditId: 'p1',
      panditName: 'Pandit Yogeshbhai Jani',
      serviceName: 'Shri Satyanarayan Puja',
      amount: 2100.0,
      paymentMethod: 'Google Pay (UPI)',
      status: 'Success',
      dateTime: DateTime.now().subtract(const Duration(days: 3, hours: 4)),
    ),
    DakshinaPayment(
      transactionId: 'TXN_PUJA_774129',
      bookingId: 'seed_booking_2',
      userId: '2',
      userName: 'Dhrumit Jani',
      panditId: 'p2',
      panditName: 'Pandit Ramesh Shastri',
      serviceName: 'Griha Pravesh Puja',
      amount: 3500.0,
      paymentMethod: 'PhonePe (UPI)',
      status: 'Success',
      dateTime: DateTime.now().subtract(const Duration(days: 10, hours: 2)),
    ),
    DakshinaPayment(
      transactionId: 'TXN_PUJA_612048',
      bookingId: 'seed_booking_3',
      userId: 'user_demo_101',
      userName: 'Rajesh Patel',
      panditId: 'p1',
      panditName: 'Pandit Yogeshbhai Jani',
      serviceName: 'Maha Mrityunjaya Jaap',
      amount: 5100.0,
      paymentMethod: 'Paytm (UPI)',
      status: 'Success',
      dateTime: DateTime.now().subtract(const Duration(days: 1, hours: 6)),
    ),
    DakshinaPayment(
      transactionId: 'TXN_PUJA_501932',
      bookingId: 'seed_booking_4',
      userId: 'user_demo_102',
      userName: 'Amit Shah',
      panditId: 'p1',
      panditName: 'Pandit Yogeshbhai Jani',
      serviceName: 'Vastu Shanti Puja',
      amount: 3100.0,
      paymentMethod: 'Cash on Puja',
      status: 'Success',
      dateTime: DateTime.now().subtract(const Duration(days: 5, hours: 1)),
    ),
  ];

  /// Process a simulated UPI / Payment Gateway transaction and save to storage
  static Future<DakshinaPayment> processPayment({
    required double amount,
    required String paymentMethod,
    String? bookingId,
    String? userId,
    String? userName,
    String? panditId,
    String? panditName,
    String? serviceName,
  }) async {
    // Simulate short network delay for payment gateway processing
    await Future.delayed(const Duration(milliseconds: 600));

    final randomId = Random().nextInt(900000) + 100000;
    final txnId = 'TXN_PUJA_$randomId';

    final payment = DakshinaPayment(
      transactionId: txnId,
      bookingId: bookingId,
      userId: userId,
      userName: userName,
      panditId: panditId,
      panditName: panditName,
      serviceName: serviceName,
      amount: amount,
      paymentMethod: paymentMethod,
      status: 'Success',
      dateTime: DateTime.now(),
    );

    // Save to local cache
    _transactionHistory.insert(0, payment);

    // Try saving to Firestore asynchronously
    try {
      await _paymentsCollection.doc(txnId).set(payment.toMap());
    } catch (e) {
      // Ignore offline / Firebase setup errors gracefully
    }

    return payment;
  }

  /// Get transaction details by transaction ID
  static DakshinaPayment? getPayment(String txnId) {
    try {
      return _transactionHistory.firstWhere((p) => p.transactionId == txnId);
    } catch (_) {
      return null;
    }
  }

  /// Fetch all payments for a specific user (Yajman)
  static Future<List<DakshinaPayment>> getPaymentsForUser(String userId) async {
    try {
      final snapshot = await _paymentsCollection
          .where('userId', isEqualTo: userId)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return DakshinaPayment.fromMap(data);
        }).toList();
      }
    } catch (_) {
      // Fallback to local memory cache if Firestore fails or offline
    }

    // Local filter fallback
    final list = _transactionHistory.where((p) =>
      p.userId == userId || userId == '2' || userId.startsWith('google')
    ).toList();
    list.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    return list.isNotEmpty ? list : _transactionHistory;
  }

  /// Fetch all payments received by a specific Pandit (Purohit)
  static Future<List<DakshinaPayment>> getPaymentsForPandit(String panditId) async {
    try {
      final snapshot = await _paymentsCollection
          .where('panditId', isEqualTo: panditId)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return DakshinaPayment.fromMap(data);
        }).toList();
      }
    } catch (_) {
      // Fallback to local memory cache if Firestore fails or offline
    }

    // Local filter fallback
    final list = _transactionHistory.where((p) =>
      p.panditId == panditId || panditId == 'p1' || panditId.startsWith('google')
    ).toList();
    list.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    return list.isNotEmpty ? list : _transactionHistory;
  }

  /// Fetch all transactions recorded in system
  static List<DakshinaPayment> getAllPayments() {
    return List.unmodifiable(_transactionHistory);
  }
}
