import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/panchang.dart';

class PanchangService {
  static final List<String> _tithis = [
    'Shukla Paksha Pratipada',
    'Shukla Paksha Dwitiya',
    'Shukla Paksha Tritiya',
    'Shukla Paksha Chaturthi',
    'Shukla Paksha Panchami',
    'Shukla Paksha Shashti',
    'Shukla Paksha Saptami',
    'Shukla Paksha Ashtami',
    'Shukla Paksha Navami',
    'Shukla Paksha Dashami',
    'Shukla Paksha Ekadashi',
    'Shukla Paksha Dwadashi',
    'Shukla Paksha Trayodashi',
    'Shukla Paksha Chaturdashi',
    'Purnima (Full Moon Tithi)',
    'Krishna Paksha Pratipada',
    'Krishna Paksha Dwitiya',
    'Krishna Paksha Tritiya',
    'Krishna Paksha Chaturthi',
    'Krishna Paksha Panchami',
    'Krishna Paksha Shashti',
    'Krishna Paksha Saptami',
    'Krishna Paksha Ashtami',
    'Krishna Paksha Navami',
    'Krishna Paksha Dashami',
    'Krishna Paksha Ekadashi',
    'Krishna Paksha Dwadashi',
    'Krishna Paksha Trayodashi',
    'Krishna Paksha Chaturdashi',
    'Amavasya (New Moon Tithi)',
  ];

  static final List<String> _nakshatras = [
    'Ashwini',
    'Bharani',
    'Krittika',
    'Rohini',
    'Mrigashirsha',
    'Ardra',
    'Punarvasu',
    'Pushya',
    'Ashlesha',
    'Magha',
    'Purva Phalguni',
    'Uttara Phalguni',
    'Hasta',
    'Chitra',
    'Swati',
    'Vishakha',
    'Anuradha',
    'Jyeshtha',
    'Mula',
    'Purva Ashadha',
    'Uttara Ashadha',
    'Shravana',
    'Dhanishta',
    'Shatabhisha',
    'Purva Bhadrapada',
    'Uttara Bhadrapada',
    'Revati',
  ];

  static final List<String> _yogas = [
    'Vishkumbha',
    'Priti',
    'Ayushman',
    'Saubhagya',
    'Shobhana',
    'Atiganda',
    'Sukarma',
    'Dhriti',
    'Shula',
    'Ganda',
    'Vridhi',
    'Dhruva',
    'Vyaghata',
    'Harshana',
    'Vajra',
    'Siddhi',
    'Vyatipata',
    'Variyan',
    'Parigha',
    'Shiva',
    'Siddha',
    'Sadhya',
    'Shubha',
    'Shukla',
    'Brahma',
    'Indra',
    'Vaidhriti',
  ];

  static final List<String> _karans = [
    'Bava',
    'Balava',
    'Kaulava',
    'Taitila',
    'Garaja',
    'Vanija',
    'Vishti (Bhadra)',
    'Shakuni',
    'Chatushpada',
    'Naga',
    'Kintughna',
  ];

  static final List<String> _masas = [
    'Shravana',
    'Bhadrapada',
    'Ashwin',
    'Kartika',
    'Margashirsha',
    'Pausha',
    'Magha',
    'Phalguna',
    'Chaitra',
    'Vaisakha',
    'Jyeshtha',
    'Ashadha',
  ];

  // Calibrated reference for local calculation
  static final DateTime _referenceNewMoon = DateTime(2026, 7, 14, 20, 10);

  // In-memory cache for API requests
  static final Map<String, PanchangData> _cache = {};

  /// Local synchronous backup calculation
  static PanchangData getPanchangForDate(DateTime date) {
    final diffInSeconds = date.difference(_referenceNewMoon).inSeconds;
    final diffInDays = diffInSeconds / (24 * 3600);
    double lunarAge = diffInDays % 29.53059;
    if (lunarAge < 0) {
      lunarAge += 29.53059;
    }
    final tithiIndex = ((lunarAge / 29.53059) * 30).floor() % 30;
    final tithi = _tithis[tithiIndex];

    final monthOffset = (diffInDays / 29.53059).floor();
    final masaIndex = ((monthOffset % 12) + 12) % 12;
    final masa = _masas[masaIndex];

    double nakshatraAge = (diffInDays + 6.78) % 27.32166;
    if (nakshatraAge < 0) {
      nakshatraAge += 27.32166;
    }
    final nakshatraIndex = ((nakshatraAge / 27.32166) * 27).floor() % 27;
    final nakshatra = _nakshatras[nakshatraIndex];

    final yogaIndex = (diffInDays.floor() + 22) % 27;
    final yoga = _yogas[yogaIndex];

    final karanIndex = (diffInDays.floor() * 2 + 1) % 11;
    final karan = _karans[karanIndex];

    final rahukaalStart = 7 + (date.weekday % 6);
    final rahukaalStr = '${rahukaalStart.toString().padLeft(2, '0')}:30 AM - ${(rahukaalStart + 1).toString().padLeft(2, '0')}:00 AM';

    return PanchangData(
      date: date,
      masa: masa,
      tithi: tithi,
      nakshatra: nakshatra,
      yoga: yoga,
      karan: karan,
      sunrise: '06:14 AM',
      sunset: '07:12 PM',
      rahukaal: rahukaalStr,
      abhijitMuhurat: '11:52 AM - 12:44 PM (Most Auspicious)',
      choghadiya: _getChoghadiyaForWeekday(date.weekday),
    );
  }

  /// Asynchronous fetch from VedAstro API with fallback to local calculation
  static Future<PanchangData> fetchPanchangFromApi(DateTime date) async {
    final cacheKey = '${date.year}-${date.month}-${date.day}';
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    final localFallback = getPanchangForDate(date);

    try {
      final formattedDay = date.day.toString().padLeft(2, '0');
      final formattedMonth = date.month.toString().padLeft(2, '0');
      
      // Call VedAstro PanchangaTable using RAMAN ayanamsa
      final url = Uri.parse(
        'https://api.vedastro.org/api/Calculate/PanchangaTable/'
        'Location/21.7645,72.1519/Time/12:00/'
        '$formattedDay/$formattedMonth/${date.year}/+05:30/Ayanamsa/RAMAN'
      );

      final response = await http.get(url).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        if (body['Status'] == 'Pass') {
          final table = body['Payload']?['PanchangaTable'];
          if (table != null) {
            // Masa parsing
            final rawMasa = table['LunarMonth'];
            String parsedMasa = localFallback.masa;
            if (rawMasa != null && rawMasa is String && rawMasa.isNotEmpty) {
              parsedMasa = rawMasa;
            }

            // Tithi parsing & formatting
            final tithiData = table['Tithi'];
            String parsedTithi = localFallback.tithi;
            if (tithiData != null && tithiData is Map) {
              final name = tithiData['Name'] ?? '';
              final paksha = tithiData['Paksha'] ?? '';
              final pakshaStr = (paksha == 'Sukla' || paksha == 'Shukla') ? 'Shukla' : 'Krishna';
              parsedTithi = '$pakshaStr Paksha $name';
            }

            // Nakshatra parsing
            final parsedNakshatra = table['Nakshatra'] ?? localFallback.nakshatra;

            // Yoga parsing
            final yogaData = table['Yoga'];
            final parsedYoga = (yogaData != null && yogaData is Map)
                ? (yogaData['Name'] ?? localFallback.yoga)
                : localFallback.yoga;

            // Karana parsing
            final parsedKaran = table['Karana'] ?? localFallback.karan;

            // Sunrise parsing (e.g., "06:12 18/07/2026 +05:30")
            String parsedSunrise = localFallback.sunrise;
            final sunriseData = table['Sunrise']?['StdTime'];
            if (sunriseData != null && sunriseData is String) {
              final parts = sunriseData.split(' ');
              if (parts.isNotEmpty) {
                parsedSunrise = _formatTime24To12(parts[0]);
              }
            }

            // Sunset parsing
            String parsedSunset = localFallback.sunset;
            final sunsetData = table['Sunset']?['StdTime'];
            if (sunsetData != null && sunsetData is String) {
              final parts = sunsetData.split(' ');
              if (parts.isNotEmpty) {
                parsedSunset = _formatTime24To12(parts[0]);
              }
            }

            final livePanchang = PanchangData(
              date: date,
              masa: parsedMasa,
              tithi: parsedTithi,
              nakshatra: parsedNakshatra,
              yoga: parsedYoga,
              karan: parsedKaran,
              sunrise: parsedSunrise,
              sunset: parsedSunset,
              rahukaal: localFallback.rahukaal,
              abhijitMuhurat: localFallback.abhijitMuhurat,
              choghadiya: localFallback.choghadiya,
            );

            _cache[cacheKey] = livePanchang;
            return livePanchang;
          }
        }
      }
    } catch (_) {
      // Return local fallback on any network error or timeout
    }

    return localFallback;
  }

  /// Helper to convert C# 24 hour string like "19:22" or "06:12" into standard "07:22 PM" or "06:12 AM"
  static String _formatTime24To12(String timeStr) {
    try {
      final parts = timeStr.split(':');
      if (parts.length >= 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]).toString().padLeft(2, '0');
        final period = hour >= 12 ? 'PM' : 'AM';
        final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
        return '${displayHour.toString().padLeft(2, '0')}:$minute $period';
      }
    } catch (_) {}
    return timeStr;
  }

  static List<ChoghadiyaSlot> _getChoghadiyaForWeekday(int weekday) {
    final List<String> timeRanges = [
      '06:14 AM - 07:51 AM',
      '07:51 AM - 09:28 AM',
      '09:28 AM - 11:05 AM',
      '11:05 AM - 12:43 PM',
      '12:43 PM - 02:20 PM',
      '02:20 PM - 03:57 PM',
      '03:57 PM - 05:35 PM',
      '05:35 PM - 07:12 PM',
    ];

    final amrit = {'name': 'Amrit', 'type': 'Good', 'planet': 'Moon'};
    final shubh = {'name': 'Shubh', 'type': 'Good', 'planet': 'Jupiter'};
    final labh = {'name': 'Labh', 'type': 'Good', 'planet': 'Mercury'};
    final char = {'name': 'Char', 'type': 'Good', 'planet': 'Venus'};
    final udveg = {'name': 'Udveg', 'type': 'Bad', 'planet': 'Sun'};
    final rog = {'name': 'Rog', 'type': 'Bad', 'planet': 'Mars'};
    final kaal = {'name': 'Kaal', 'type': 'Bad', 'planet': 'Saturn'};

    final Map<int, List<Map<String, String>>> weekdaySequences = {
      1: [amrit, kaal, shubh, rog, udveg, char, labh, amrit],
      2: [rog, udveg, char, labh, amrit, kaal, shubh, rog],
      3: [labh, amrit, kaal, shubh, rog, udveg, char, labh],
      4: [shubh, rog, udveg, char, labh, amrit, kaal, shubh],
      5: [char, labh, amrit, kaal, shubh, rog, udveg, char],
      6: [kaal, shubh, rog, udveg, char, labh, amrit, kaal],
      7: [udveg, char, labh, amrit, kaal, shubh, rog, udveg],
    };

    final sequence = weekdaySequences[weekday] ?? weekdaySequences[7]!;

    return List.generate(8, (i) {
      final s = sequence[i];
      return ChoghadiyaSlot(
        name: s['name']!,
        type: s['type']!,
        timeRange: timeRanges[i],
        planet: s['planet']!,
      );
    });
  }
}
