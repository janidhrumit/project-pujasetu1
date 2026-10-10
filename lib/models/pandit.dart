class Pandit {
  final String id;
  String name;
  String photoAsset;
  final String phone;
  final String bio;
  final List<String> languages;
  final List<String> services;
  final List<String> tags;
  final Map<String, double> serviceDakshina;
  final bool isVerified;
  final bool isActive;
  final bool isAvailable;
  final double rating;
  final int experienceYears;
  final double? latitude;
  final double? longitude;
  final String? locationAddress;

  Pandit({
    required this.id,
    required this.name,
    required this.photoAsset,
    required this.phone,
    required this.bio,
    required this.languages,
    required this.services,
    required this.tags,
    this.serviceDakshina = const {},
    this.isVerified = true,
    this.isActive = true,
    this.isAvailable = true,
    this.rating = 4.9,
    this.experienceYears = 15,
    this.latitude,
    this.longitude,
    this.locationAddress,
  });

  Pandit copyWith({
    String? id,
    String? name,
    String? photoAsset,
    String? phone,
    String? bio,
    List<String>? languages,
    List<String>? services,
    List<String>? tags,
    Map<String, double>? serviceDakshina,
    bool? isVerified,
    bool? isActive,
    bool? isAvailable,
    double? rating,
    int? experienceYears,
    double? latitude,
    double? longitude,
    String? locationAddress,
  }) {
    return Pandit(
      id: id ?? this.id,
      name: name ?? this.name,
      photoAsset: photoAsset ?? this.photoAsset,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      languages: languages ?? this.languages,
      services: services ?? this.services,
      tags: tags ?? this.tags,
      serviceDakshina: serviceDakshina ?? this.serviceDakshina,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      isAvailable: isAvailable ?? this.isAvailable,
      rating: rating ?? this.rating,
      experienceYears: experienceYears ?? this.experienceYears,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAddress: locationAddress ?? this.locationAddress,
    );
  }

  double getDakshina(String serviceName) {
    if (serviceDakshina.containsKey(serviceName)) {
      return serviceDakshina[serviceName]!;
    }
    final lower = serviceName.toLowerCase();
    if (lower.contains('navchandi') || lower.contains('murti')) {
      return 11000.0;
    }
    if (lower.contains('marriage')) {
      return 15000.0;
    }
    if (lower.contains('grah') || lower.contains('vastu') || lower.contains('janoi')) {
      return 5100.0;
    }
    if (lower.contains('randal')) {
      return 3100.0;
    }
    if (lower.contains('satyanarayan')) {
      return 2100.0;
    }
    return 1100.0;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'photoAsset': photoAsset,
      'phone': phone,
      'bio': bio,
      'languages': languages,
      'services': services,
      'tags': tags,
      'serviceDakshina': serviceDakshina,
      'isVerified': isVerified,
      'isActive': isActive,
      'isAvailable': isAvailable,
      'rating': rating,
      'experienceYears': experienceYears,
      'latitude': latitude,
      'longitude': longitude,
      'locationAddress': locationAddress,
    };
  }

  factory Pandit.fromMap(Map<String, dynamic> map) {
    Map<String, double> dakshinaMap = {};
    if (map['serviceDakshina'] != null) {
      final rawDakshina = map['serviceDakshina'];
      if (rawDakshina is Map) {
        dakshinaMap = rawDakshina.map((key, value) {
          final doubleVal = (value is num) ? value.toDouble() : double.tryParse(value.toString()) ?? 1100.0;
          return MapEntry(key.toString(), doubleVal);
        });
      }
    }

    return Pandit(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      photoAsset: map['photoAsset'] ?? '',
      phone: map['phone'] ?? '',
      bio: map['bio'] ?? '',
      languages: List<String>.from(map['languages'] ?? []),
      services: List<String>.from(map['services'] ?? []),
      tags: List<String>.from(map['tags'] ?? []),
      serviceDakshina: dakshinaMap,
      isVerified: map['isVerified'] as bool? ?? true,
      isActive: map['isActive'] as bool? ?? true,
      isAvailable: map['isAvailable'] as bool? ?? true,
      rating: (map['rating'] as num?)?.toDouble() ?? 4.9,
      experienceYears: (map['experienceYears'] as num?)?.toInt() ?? 15,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      locationAddress: map['locationAddress'] as String?,
    );
  }
}

