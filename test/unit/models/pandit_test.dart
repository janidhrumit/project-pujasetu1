import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/models/pandit.dart';

void main() {
  group('Pandit Model & Dakshina Calculation Tests', () {
    final testPandit = Pandit(
      id: 'p_test',
      name: 'Test Pandit Ji',
      photoAsset: 'assets/images/pandit1.JPG',
      phone: '+919999999999',
      bio: 'Expert in Vedic Pujas',
      languages: ['Sanskrit', 'Hindi', 'Gujarati'],
      services: ['Navchandi Yagna', 'Satyanarayan Katha', 'Custom Puja'],
      tags: ['Experienced', 'Punctual'],
      serviceDakshina: {
        'Navchandi Yagna': 11000.0,
        'Satyanarayan Katha': 2100.0,
      },
    );

    test('getDakshina returns configured fee when service exists in map', () {
      expect(testPandit.getDakshina('Navchandi Yagna'), 11000.0);
      expect(testPandit.getDakshina('Satyanarayan Katha'), 2100.0);
    });

    test('getDakshina calculates auspicious defaults for standard rituals', () {
      expect(testPandit.getDakshina('Marriage Ceremony'), 15000.0);
      expect(testPandit.getDakshina('Grah Shanti Puja'), 5100.0);
      expect(testPandit.getDakshina('Vastu Shanti'), 5100.0);
      expect(testPandit.getDakshina('Randal Ma Puja'), 3100.0);
      expect(testPandit.getDakshina('Any Unspecified Puja'), 1100.0);
    });

    test('toMap and fromMap preserves services and dakshina mappings', () {
      final map = testPandit.toMap();
      final restored = Pandit.fromMap(map);

      expect(restored.id, testPandit.id);
      expect(restored.name, testPandit.name);
      expect(restored.services, contains('Navchandi Yagna'));
      expect(restored.serviceDakshina['Navchandi Yagna'], 11000.0);
    });
  });
}
