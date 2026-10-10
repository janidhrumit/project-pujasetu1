class ChoghadiyaSlot {
  final String name;
  final String type; // 'Good', 'Neutral', 'Bad'
  final String timeRange;
  final String planet;

  ChoghadiyaSlot({
    required this.name,
    required this.type,
    required this.timeRange,
    required this.planet,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'type': type,
      'timeRange': timeRange,
      'planet': planet,
    };
  }

  factory ChoghadiyaSlot.fromMap(Map<String, dynamic> map) {
    return ChoghadiyaSlot(
      name: map['name'] ?? '',
      type: map['type'] ?? 'Good',
      timeRange: map['timeRange'] ?? '',
      planet: map['planet'] ?? '',
    );
  }
}

class PanchangData {
  final DateTime date;
  final String masa;
  final String tithi;
  final String nakshatra;
  final String yoga;
  final String karan;
  final String sunrise;
  final String sunset;
  final String rahukaal;
  final String abhijitMuhurat;
  final List<ChoghadiyaSlot> choghadiya;

  PanchangData({
    required this.date,
    required this.masa,
    required this.tithi,
    required this.nakshatra,
    required this.yoga,
    required this.karan,
    required this.sunrise,
    required this.sunset,
    required this.rahukaal,
    required this.abhijitMuhurat,
    required this.choghadiya,
  });
}
