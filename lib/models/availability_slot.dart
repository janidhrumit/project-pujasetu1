class AvailabilitySlot {
  final String day;
  final String timeRange;
  bool isAvailable;

  AvailabilitySlot({
    required this.day,
    required this.timeRange,
    this.isAvailable = true,
  });
}

