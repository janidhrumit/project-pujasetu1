import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/google_map_address_picker.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../theme/app_theme.dart';
import '../providers/pandit_address_provider.dart';

class EditPanditAddressScreen extends ConsumerStatefulWidget {
  const EditPanditAddressScreen({super.key});

  @override
  ConsumerState<EditPanditAddressScreen> createState() =>
      _EditPanditAddressScreenState();
}

class _EditPanditAddressScreenState extends ConsumerState<EditPanditAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final GlobalKey<GoogleMapAddressPickerState> _mapPickerKey =
      GlobalKey<GoogleMapAddressPickerState>();

  late final TextEditingController _addressLineController;
  late final TextEditingController _cityController;
  late final TextEditingController _stateController;
  late double _initialLat;
  late double _initialLng;

  @override
  void initState() {
    super.initState();
    final address = ref.read(panditAddressProvider);
    _addressLineController = TextEditingController(text: address.addressLine);
    _cityController = TextEditingController(text: address.city);
    _stateController = TextEditingController(text: address.state);
    _initialLat = address.latitude;
    _initialLng = address.longitude;
  }

  @override
  void dispose() {
    _addressLineController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  void _saveAddress() {
    if (!_formKey.currentState!.validate()) return;

    final double lat = _mapPickerKey.currentState?.latitude ?? _initialLat;
    final double lng = _mapPickerKey.currentState?.longitude ?? _initialLng;

    ref.read(panditAddressProvider.notifier).updateAddress(
          addressLine: _addressLineController.text.trim(),
          city: _cityController.text.trim(),
          stateName: _stateController.text.trim(),
          latitude: lat,
          longitude: lng,
        );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Address & Location updated successfully')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Edit Address'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.cardDark.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Update Your Address & Pin Location',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Integrated Google Maps Address Picker
                  GoogleMapAddressPicker(
                    key: _mapPickerKey,
                    addressController: _addressLineController,
                    labelText: 'Address Line',
                    hintText: 'Enter Street, Society, Landmark...',
                    initialLat: _initialLat,
                    initialLng: _initialLng,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter address line';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _cityController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'City',
                      labelStyle: TextStyle(color: Colors.white54),
                      hintText: 'Enter City',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter city';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _stateController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'State',
                      labelStyle: TextStyle(color: Colors.white54),
                      hintText: 'Enter State',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter state';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Save Address',
                    onPressed: _saveAddress,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
