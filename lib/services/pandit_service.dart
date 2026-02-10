import 'dart:async';

import '../models/pandit.dart';

class PanditService {
  final List<Pandit> _pandits = [
    Pandit(
      id: 'p1',
      name: 'Pandit Yogeshbhai Jani',
      photoAsset: 'assets/images/pandit1.png',
      phone: '+9178945126588 ',
      bio:
          'Expert in Vedic rituals, Griha Pravesh, and marriage ceremonies with 15+ years of experience.',
      languages: ['Hindi', 'Sanskrit', 'English'],
      services: ['Puja', 'Marriage', 'Griha Pravesh'],
      tags: ['Calm', 'Punctual', 'Highly Rated'],
    ),
    Pandit(
      id: 'p2',
      name: 'Pandit Sandipbhai Jani',
      photoAsset: 'assets/images/pandit2.png',
      phone: '+91 98765 22222',
      bio:
          'Kundali and Vastu specialist, guiding families towards harmony and prosperity.',
      languages: ['Hindi', 'Gujarati'],
      services: ['Kundali', 'Vastu'],
      tags: ['Friendly', 'Detail Oriented'],
    ),
    Pandit(
      id: 'p3',
      name: 'Pandit Dhrumitbhai Jani',
      photoAsset: 'assets/images/pandit3.png',
      phone: '+91 98765 33333',
      bio: 'Specialist in Satyanarayan Katha and spiritual counselling.',
      languages: ['Hindi', 'Gujarati', 'English'],
      services: ['Puja', 'Kundali'],
      tags: ['Devotional', 'Soft Spoken'],
    ),
  ];

  Future<List<Pandit>> fetchPandits() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _pandits;
  }

  // Simple in-memory edit for demo (name & photo)
  Future<Pandit> updatePanditDisplay({
    required String id,
    required String name,
    required String photoAsset,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _pandits.indexWhere((p) => p.id == id);
    if (index == -1) throw Exception('Pandit not found');
    _pandits[index].name = name;
    _pandits[index].photoAsset = photoAsset;
    return _pandits[index];
  }
}

