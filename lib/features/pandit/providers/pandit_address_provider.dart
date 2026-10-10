import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../auth/providers/auth_providers.dart';
import '../../../models/user_role.dart';

class PanditAddress {
  final String addressLine;
  final String city;
  final String state;
  final double latitude;
  final double longitude;

  const PanditAddress({
    required this.addressLine,
    required this.city,
    required this.state,
    this.latitude = 21.7645,
    this.longitude = 72.1519,
  });

  PanditAddress copyWith({
    String? addressLine,
    String? city,
    String? state,
    double? latitude,
    double? longitude,
  }) {
    return PanditAddress(
      addressLine: addressLine ?? this.addressLine,
      city: city ?? this.city,
      state: state ?? this.state,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

class PanditAddressNotifier extends StateNotifier<PanditAddress> {
  final String? _panditId;
  StreamSubscription? _subscription;

  PanditAddressNotifier(this._panditId)
      : super(
          const PanditAddress(
            addressLine: 's.t.bus stand near',
            city: 'Bhavnagar',
            state: 'Gujarat',
            latitude: 21.7645,
            longitude: 72.1519,
          ),
        ) {
    _listenToAddress();
  }

  void _listenToAddress() {
    if (_panditId == null) return;

    _subscription = FirebaseFirestore.instance
        .collection('pandits')
        .doc(_panditId)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists && snapshot.data() != null) {
        final data = snapshot.data()!;
        state = PanditAddress(
          addressLine: data['addressLine'] as String? ?? 's.t.bus stand near',
          city: data['city'] as String? ?? 'Bhavnagar',
          state: data['state'] as String? ?? 'Gujarat',
          latitude: (data['latitude'] as num?)?.toDouble() ?? 21.7645,
          longitude: (data['longitude'] as num?)?.toDouble() ?? 72.1519,
        );
      }
    });
  }

  Future<void> updateAddress({
    required String addressLine,
    required String city,
    required String stateName,
    double? latitude,
    double? longitude,
  }) async {
    final lat = latitude ?? state.latitude;
    final lng = longitude ?? state.longitude;

    state = state.copyWith(
      addressLine: addressLine,
      city: city,
      state: stateName,
      latitude: lat,
      longitude: lng,
    );

    if (_panditId != null) {
      await FirebaseFirestore.instance
          .collection('pandits')
          .doc(_panditId)
          .update({
        'addressLine': addressLine,
        'city': city,
        'state': stateName,
        'latitude': lat,
        'longitude': lng,
      });
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

final panditAddressProvider =
    StateNotifierProvider<PanditAddressNotifier, PanditAddress>(
  (ref) {
    final auth = ref.watch(authControllerProvider);
    final user = auth.user;
    final String? panditId = (user != null && user.role == UserRole.pandit) ? user.id : null;
    return PanditAddressNotifier(panditId);
  },
);

