import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/pandit.dart';

class PanditService {
  final FirebaseFirestore? _customFirestore;
  PanditService({FirebaseFirestore? firestore}) : _customFirestore = firestore;

  CollectionReference? get _panditsCollection {
    try {
      return (_customFirestore ?? FirebaseFirestore.instance).collection('pandits');
    } catch (_) {
      return null;
    }
  }

  static final List<Pandit> defaultPandits = [
    Pandit(
      id: 'p1',
      name: 'Pandit Yogeshbhai Jani',
      photoAsset: 'assets/images/pandit1.JPG',
      phone: '+91 9714301943',
      bio:
          'Expert in Vedic rituals, Navchandi Yagna, Randal Ma Puja, Janoi Sanskar, Murti Pratishtha, Grah Shanti & Marriage ceremonies with 18+ years of experience.',
      languages: ['Hindi', 'Sanskrit', 'English', 'Gujarati'],
      services: [
        'Navchandi Yagna',
        'Randal Ma Puja',
        'Janoi Sanskar',
        'Murti Pratishtha',
        'Satyanarayan Katha',
        'Grah Shanti',
        'Vastu Shanti',
        'Griha Pravesh',
        'Marriage',
      ],
      serviceDakshina: {
        'Navchandi Yagna': 11000.0,
        'Randal Ma Puja': 3100.0,
        'Janoi Sanskar': 5100.0,
        'Murti Pratishtha': 11000.0,
        'Satyanarayan Katha': 2100.0,
        'Grah Shanti': 5100.0,
        'Vastu Shanti': 5100.0,
        'Griha Pravesh': 5100.0,
        'Marriage': 15000.0,
      },
      tags: ['Calm', 'Punctual', 'Highly Rated'],
      isVerified: true,
      isActive: true,
      isAvailable: true,
      rating: 4.95,
      experienceYears: 18,
      latitude: 21.7645,
      longitude: 72.1519,
      locationAddress: 'Kalanala, Bhavnagar, Gujarat',
    ),
    Pandit(
      id: 'p2',
      name: 'Pandit Sandipbhai Jani',
      photoAsset: 'assets/images/pandit2.JPG',
      phone: '+91 9924516140',
      bio:
          'Specialist in Narayanbali, Panchbali, Shraddha Kary, Pitru Kary, Janmakshar Dosh, Grah Shanti, Kaal Sarp Dosh, Kundali & Vastu.',
      languages: ['Hindi', 'Gujarati', 'Sanskrit'],
      services: [
        'Narayanbali',
        'Panchbali',
        'Shraddha Kary',
        'Pitru Kary',
        'Janmakshar Dosh',
        'Grah Shanti',
        'Kaal Sarp Dosh Nivaran',
        'Kundali',
        'Vastu',
      ],
      serviceDakshina: {
        'Narayanbali': 7500.0,
        'Panchbali': 5100.0,
        'Shraddha Kary': 3100.0,
        'Pitru Kary': 5100.0,
        'Janmakshar Dosh': 3500.0,
        'Grah Shanti': 5100.0,
        'Kaal Sarp Dosh Nivaran': 11000.0,
        'Kundali': 1100.0,
        'Vastu': 5100.0,
      },
      tags: ['Friendly', 'Detail Oriented', 'Ritual Specialist'],
      isVerified: true,
      isActive: true,
      isAvailable: true,
      rating: 4.88,
      experienceYears: 14,
      latitude: 21.7820,
      longitude: 72.1400,
      locationAddress: 'Ghogha Circle, Bhavnagar, Gujarat',
    ),
    Pandit(
      id: 'p3',
      name: 'Pandit Dhrumitbhai Jani',
      photoAsset: 'assets/images/pandit3.JPG',
      phone: '+91 786198681',
      bio:
          'Specialist in Satyanarayan Katha, Randal Ma Puja, Mantra Jaap, Rudrabhishek, Mahamrityunjaya Jaap, and Laxmi Kuber Puja.',
      languages: ['Hindi', 'Gujarati', 'English'],
      services: [
        'Satyanarayan Katha',
        'Randal Ma Puja',
        'Mantra Jaap',
        'Navchandi Yagna',
        'Rudrabhishek',
        'Mahamrityunjaya Jaap',
        'Laxmi Kuber Puja',
      ],
      serviceDakshina: {
        'Satyanarayan Katha': 2100.0,
        'Randal Ma Puja': 3100.0,
        'Mantra Jaap': 2500.0,
        'Navchandi Yagna': 11000.0,
        'Rudrabhishek': 5100.0,
        'Mahamrityunjaya Jaap': 7500.0,
        'Laxmi Kuber Puja': 3500.0,
      },
      tags: ['Devotional', 'Soft Spoken', 'Vedic Chanting'],
      isVerified: true,
      isActive: true,
      isAvailable: true,
      rating: 4.92,
      experienceYears: 10,
      latitude: 21.7500,
      longitude: 72.1650,
      locationAddress: 'Waghawadi Road, Bhavnagar, Gujarat',
    ),
  ];

  Future<void> _seedIfEmpty() async {
    final collection = _panditsCollection;
    if (collection == null) return;
    try {
      debugPrint('DEBUG: Checking if pandits collection is empty...');
      final snapshot = await collection.limit(1).get();
      if (snapshot.docs.isEmpty) {
        debugPrint('DEBUG: Pandits collection is empty. Seeding default data...');
        for (final pandit in defaultPandits) {
          final data = pandit.toMap();
          data['addressLine'] = 's.t.bus stand ke pass';
          data['city'] = 'Bhavnagar';
          data['state'] = 'Gujarat';
          await collection.doc(pandit.id).set(data);
          debugPrint('DEBUG: Seeded default pandit: ${pandit.name} (${pandit.id})');
        }
      } else {
        debugPrint('DEBUG: Pandits collection already has data. Skipping seed.');
      }
    } catch (e, st) {
      debugPrint('DEBUG ERROR in _seedIfEmpty (continuing with default pandits): $e\n$st');
    }
  }

  Future<List<Pandit>> fetchPandits() async {
    final collection = _panditsCollection;
    if (collection == null) {
      return List.from(defaultPandits);
    }
    try {
      debugPrint('DEBUG: fetchPandits() called');
      await _seedIfEmpty();
      debugPrint('DEBUG: Querying pandits collection...');
      final snapshot = await collection.get();
      debugPrint('DEBUG: Query success. Document count: ${snapshot.docs.length}');
      if (snapshot.docs.isEmpty) {
        return List.from(defaultPandits);
      }
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Pandit.fromMap(data);
      }).toList();
    } catch (e, st) {
      debugPrint('DEBUG ERROR in fetchPandits (falling back to default pandits): $e\n$st');
      return List.from(defaultPandits);
    }
  }

  Future<Pandit> updatePanditDisplay({
    required String id,
    required String name,
    required String photoAsset,
  }) async {
    final collection = _panditsCollection;
    if (collection != null) {
      try {
        debugPrint('DEBUG: updatePanditDisplay called for $id');
        await collection.doc(id).set({
          'name': name,
          'photoAsset': photoAsset,
        }, SetOptions(merge: true));

        final doc = await collection.doc(id).get();
        if (doc.exists && doc.data() != null) {
          final data = doc.data() as Map<String, dynamic>;
          data['id'] = doc.id;
          return Pandit.fromMap(data);
        }
      } catch (e, st) {
        debugPrint('DEBUG ERROR in updatePanditDisplay: $e\n$st');
      }
    }
    final pandit = defaultPandits.firstWhere((p) => p.id == id, orElse: () => defaultPandits.first);
    pandit.name = name;
    pandit.photoAsset = photoAsset;
    return pandit;
  }

  Future<void> updateFullPandit(Pandit updatedPandit) async {
    final index = defaultPandits.indexWhere((p) => p.id == updatedPandit.id);
    if (index != -1) {
      defaultPandits[index] = updatedPandit;
    }
    final collection = _panditsCollection;
    if (collection != null) {
      try {
        debugPrint('DEBUG: updateFullPandit called for ${updatedPandit.id}');
        if (updatedPandit.id.isNotEmpty) {
          await collection.doc(updatedPandit.id).set(
            updatedPandit.toMap(),
            SetOptions(merge: true),
          );
        }
      } catch (e) {
        debugPrint('DEBUG ERROR in updateFullPandit: $e');
      }
    }
  }

  Future<void> createPandit(Pandit pandit) async {
    final collection = _panditsCollection;
    if (collection != null) {
      try {
        debugPrint('DEBUG: createPandit called');
        final docRef = collection.doc();
        final data = pandit.toMap();
        data['addressLine'] = 's.t.bus stand ke pass';
        data['city'] = 'Bhavnagar';
        data['state'] = 'Gujarat';
        data['id'] = docRef.id;
        await docRef.set(data);
        debugPrint('DEBUG: createPandit success. Doc ID: ${docRef.id}');
        return;
      } catch (e, st) {
        debugPrint('DEBUG ERROR in createPandit: $e\n$st');
      }
    }
    defaultPandits.add(pandit);
  }
}
