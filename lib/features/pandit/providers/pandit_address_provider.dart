import 'package:flutter_riverpod/flutter_riverpod.dart';

class PanditAddress {
  final String addressLine;
  final String city;
  final String state;

  const PanditAddress({
    required this.addressLine,
    required this.city,
    required this.state,
  });

  PanditAddress copyWith({
    String? addressLine,
    String? city,
    String? state,
  }) {
    return PanditAddress(
      addressLine: addressLine ?? this.addressLine,
      city: city ?? this.city,
      state: state ?? this.state,
    );
  }
}

class PanditAddressNotifier extends StateNotifier<PanditAddress> {
  PanditAddressNotifier()
      : super(
          const PanditAddress(
            addressLine: 's.t.bus stand ke pass',
            city: 'Bhavnagar',
            state: 'Gujarat',
          ),
        );

  void updateAddress({
    required String addressLine,
    required String city,
    required String state,
  }) {
    this.state = this.state.copyWith(
          addressLine: addressLine,
          city: city,
          state: state,
        );
  }
}

final panditAddressProvider =
    StateNotifierProvider<PanditAddressNotifier, PanditAddress>(
  (ref) => PanditAddressNotifier(),
);
