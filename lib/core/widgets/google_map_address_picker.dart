import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;

import '../../theme/app_theme.dart';

/// Reusable Google Maps Address & Location Picker component.
///
/// Features:
/// 1. Address input field with search button (supports cross-platform HTTP geocoding).
/// 2. Latitude & Longitude display fields positioned prominently ABOVE the map.
/// 3. Interactive Map widgeantit displaying pin marker & fallback preview card.
/// 4. "Use My Current Location" GPS auto-fill button.
class GoogleMapAddressPicker extends StatefulWidget {
  final TextEditingController addressController;
  final String labelText;
  final String hintText;
  final double initialLat;
  final double initialLng;
  final String? Function(String?)? validator;
  final Function(double lat, double lng, String address)? onLocationChanged;

  const GoogleMapAddressPicker({
    super.key,
    required this.addressController,
    this.labelText = 'Address',
    this.hintText = 'Enter house/building, street, landmark...',
    this.initialLat = 21.7645, // Default Bhavnagar / Gujarat center
    this.initialLng = 72.1519,
    this.validator,
    this.onLocationChanged,
  });

  @override
  State<GoogleMapAddressPicker> createState() => GoogleMapAddressPickerState();
}

class GoogleMapAddressPickerState extends State<GoogleMapAddressPicker> {
  GoogleMapController? _mapController;

  late double _currentLat;
  late double _currentLng;
  final TextEditingController _latController = TextEditingController();
  final TextEditingController _lngController = TextEditingController();

  bool _isSearching = false;
  bool _isGettingLocation = false;
  bool _isMapPreviewMode = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _currentLat = widget.initialLat;
    _currentLng = widget.initialLng;
    _updateCoordinateControllers(_currentLat, _currentLng);
  }

  @override
  void dispose() {
    _latController.dispose();
    _lngController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  double get latitude => _currentLat;
  double get longitude => _currentLng;

  void _updateCoordinateControllers(double lat, double lng) {
    _latController.text = lat.toStringAsFixed(6);
    _lngController.text = lng.toStringAsFixed(6);
  }

  void _notifyLocationChanged(double lat, double lng, String address) {
    if (widget.onLocationChanged != null) {
      widget.onLocationChanged!(lat, lng, address);
    }
  }

  /// Panning map to specified Lat/Lng and placing marker
  Future<void> _updateLocation(double lat, double lng, {bool updateAddressField = true}) async {
    setState(() {
      _currentLat = lat;
      _currentLng = lng;
      _errorMessage = null;
    });

    _updateCoordinateControllers(lat, lng);

    if (_mapController != null) {
      await _mapController!.animateCamera(
        CameraUpdate.newLatLng(LatLng(lat, lng)),
      );
    }

    if (updateAddressField) {
      await _reverseGeocode(lat, lng);
    } else {
      _notifyLocationChanged(lat, lng, widget.addressController.text);
    }
  }

  /// Convert address text into Lat/Lng coordinates (Native + HTTP Fallback for Web)
  Future<void> _searchAddressLocation() async {
    final address = widget.addressController.text.trim();
    if (address.isEmpty) {
      setState(() => _errorMessage = 'Please enter an address to search');
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      _isSearching = true;
      _errorMessage = null;
    });

    try {
      // 1. Try native geocoding package
      List<Location> locations = [];
      try {
        locations = await locationFromAddress(address);
      } catch (_) {
        // Native geocoding plugin failed or not implemented on current platform
      }

      if (locations.isNotEmpty) {
        final loc = locations.first;
        await _updateLocation(loc.latitude, loc.longitude, updateAddressField: false);
      } else {
        // 2. Fallback to OpenStreetMap Nominatim HTTP Geocoding API (Works 100% on Web & Mobile)
        final url = Uri.parse(
          'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(address)}&format=json&limit=1',
        );
        final response = await http.get(url, headers: {'User-Agent': 'PujaSetuApp/1.0'});

        if (response.statusCode == 200) {
          final List data = json.decode(response.body);
          if (data.isNotEmpty) {
            final double lat = double.parse(data[0]['lat'].toString());
            final double lng = double.parse(data[0]['lon'].toString());
            await _updateLocation(lat, lng, updateAddressField: false);
          } else {
            setState(() => _errorMessage = 'Location not found for entered address');
          }
        } else {
          setState(() => _errorMessage = 'Location search failed');
        }
      }
    } catch (e) {
      setState(() => _errorMessage = 'Could not locate address on map');
    } finally {
      setState(() => _isSearching = false);
    }
  }

  /// Convert Lat/Lng into readable address string (Native + HTTP Fallback)
  Future<void> _reverseGeocode(double lat, double lng) async {
    try {
      List<Placemark> placemarks = [];
      try {
        placemarks = await placemarkFromCoordinates(lat, lng);
      } catch (_) {}

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        List<String> addressParts = [];

        if (place.name != null && place.name!.isNotEmpty && place.name != place.street) {
          addressParts.add(place.name!);
        }
        if (place.street != null && place.street!.isNotEmpty) {
          addressParts.add(place.street!);
        }
        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          addressParts.add(place.subLocality!);
        }
        if (place.locality != null && place.locality!.isNotEmpty) {
          addressParts.add(place.locality!);
        }
        if (place.postalCode != null && place.postalCode!.isNotEmpty) {
          addressParts.add(place.postalCode!);
        }

        final formattedAddress = addressParts.isNotEmpty
            ? addressParts.join(', ')
            : '${place.locality ?? ''}, ${place.administrativeArea ?? ''}';

        if (formattedAddress.trim().isNotEmpty) {
          widget.addressController.text = formattedAddress;
          _notifyLocationChanged(lat, lng, formattedAddress);
          return;
        }
      }

      // Fallback reverse geocoding HTTP API
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?lat=$lat&lon=$lng&format=json',
      );
      final response = await http.get(url, headers: {'User-Agent': 'PujaSetuApp/1.0'});
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data != null && data['display_name'] != null) {
          final String formattedAddress = data['display_name'];
          widget.addressController.text = formattedAddress;
          _notifyLocationChanged(lat, lng, formattedAddress);
        }
      }
    } catch (e) {
      _notifyLocationChanged(lat, lng, widget.addressController.text);
    }
  }

  /// Fetch user current GPS location using Geolocator
  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
      _errorMessage = null;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _errorMessage = 'Location services are disabled on device');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _errorMessage = 'Location permission denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _errorMessage = 'Location permission permanently denied');
        return;
      }

      Position position = await Geolocator.getCurrentPosition();

      await _updateLocation(position.latitude, position.longitude, updateAddressField: true);
    } catch (e) {
      setState(() => _errorMessage = 'Failed to get current location');
    } finally {
      setState(() => _isGettingLocation = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final LatLng currentPosition = LatLng(_currentLat, _currentLng);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Address Text Field with Search Button
        TextFormField(
          controller: widget.addressController,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: widget.labelText,
            labelStyle: const TextStyle(color: Colors.white70),
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: Colors.white38),
            prefixIcon: const Icon(Icons.location_on_outlined, color: AppColors.saffron),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_isSearching)
                  const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.saffron),
                    ),
                  )
                else
                  IconButton(
                    icon: const Icon(Icons.search, color: AppColors.saffron),
                    tooltip: 'Search Address on Map',
                    onPressed: _searchAddressLocation,
                  ),
              ],
            ),
          ),
          validator: widget.validator ??
              (v) => (v == null || v.trim().isEmpty) ? 'Please enter address' : null,
        ),

        const SizedBox(height: 8),

        // 2. GPS Location Button & Mode Toggle Bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: _isGettingLocation ? null : _getCurrentLocation,
              icon: _isGettingLocation
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.saffron),
                    )
                  : const Icon(Icons.my_location, size: 18, color: AppColors.saffron),
              label: Text(
                _isGettingLocation ? 'Fetching GPS...' : 'Use My Current Location',
                style: const TextStyle(
                  color: AppColors.saffron,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
            InkWell(
              onTap: () => setState(() => _isMapPreviewMode = !_isMapPreviewMode),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _isMapPreviewMode ? AppColors.saffron.withValues(alpha: 0.2) : Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isMapPreviewMode ? AppColors.saffron : Colors.white24,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _isMapPreviewMode ? Icons.pin_drop : Icons.map_outlined,
                      size: 14,
                      color: AppColors.saffron,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isMapPreviewMode ? 'Card Mode' : 'Live Map',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        if (_errorMessage != null) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              _errorMessage!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 12),
            ),
          ),
        ],

        const SizedBox(height: 8),

        // 3. ⭐ PROMINENT LATITUDE & LONGITUDE DISPLAY FIELDS (MOVED ABOVE THE MAP)
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _latController,
                readOnly: true,
                style: const TextStyle(color: AppColors.saffron, fontSize: 13, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  labelText: 'Latitude',
                  labelStyle: const TextStyle(color: Colors.white70, fontSize: 12),
                  filled: true,
                  fillColor: Colors.black38,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.saffron.withValues(alpha: 0.3)),
                  ),
                  prefixIcon: const Icon(Icons.explore_outlined, size: 16, color: AppColors.saffron),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: _lngController,
                readOnly: true,
                style: const TextStyle(color: AppColors.saffron, fontSize: 13, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  labelText: 'Longitude',
                  labelStyle: const TextStyle(color: Colors.white70, fontSize: 12),
                  filled: true,
                  fillColor: Colors.black38,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.saffron.withValues(alpha: 0.3)),
                  ),
                  prefixIcon: const Icon(Icons.explore_outlined, size: 16, color: AppColors.saffron),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // 4. MAP CONTAINER WITH INTERACTIVE CARD & GOOGLE MAP
        Container(
          height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.saffron.withValues(alpha: 0.5), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: _isMapPreviewMode
                ? Stack(
                    children: [
                      // Static map image displaying selected coordinates
                      Positioned.fill(
                        child: Image.network(
                          'https://maps.googleapis.com/maps/api/staticmap'
                          '?center=$_currentLat,$_currentLng'
                          '&zoom=15'
                          '&size=600x300'
                          '&scale=2'
                          '&markers=color:red%7C$_currentLat,$_currentLng'
                          '&key=AIzaSyB9VJSVKFB2V6b8NFbYit2TuYH14eZFm84',
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: CircularProgressIndicator(color: AppColors.saffron),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            // Offline/error fallback card
                            return Container(
                              color: const Color(0xFF1E1E2E),
                              padding: const EdgeInsets.all(16),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.location_off, color: Colors.white54, size: 40),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Map Loading Offline',
                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Lat: ${_currentLat.toStringAsFixed(6)} | Lng: ${_currentLng.toStringAsFixed(6)}',
                                      style: const TextStyle(color: AppColors.saffron, fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      // Text overlay for address details
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.85),
                                Colors.black.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                          child: Text(
                            widget.addressController.text.isNotEmpty
                                ? widget.addressController.text
                                : 'Lat: ${_currentLat.toStringAsFixed(6)} | Lng: ${_currentLng.toStringAsFixed(6)}',
                            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  )
                : Stack(
                    children: [
                      GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: currentPosition,
                          zoom: 15,
                        ),
                        onMapCreated: (controller) {
                          _mapController = controller;
                        },
                        onTap: (latLng) {
                          _updateLocation(latLng.latitude, latLng.longitude, updateAddressField: true);
                        },
                        markers: {
                          Marker(
                            markerId: const MarkerId('selected_location'),
                            position: currentPosition,
                            draggable: true,
                            infoWindow: InfoWindow(
                              title: widget.addressController.text.isNotEmpty
                                  ? widget.addressController.text
                                  : 'Selected Location',
                              snippet: 'Lat: ${_currentLat.toStringAsFixed(4)}, Lng: ${_currentLng.toStringAsFixed(4)}',
                            ),
                            onDragEnd: (newLatLng) {
                              _updateLocation(newLatLng.latitude, newLatLng.longitude, updateAddressField: true);
                            },
                          ),
                        },
                        zoomControlsEnabled: true,
                        myLocationButtonEnabled: false,
                        myLocationEnabled: true,
                        compassEnabled: true,
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.75),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.touch_app, size: 14, color: AppColors.saffron),
                              SizedBox(width: 4),
                              Text(
                                'Tap map or drag pin to adjust location',
                                style: TextStyle(color: Colors.white, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
