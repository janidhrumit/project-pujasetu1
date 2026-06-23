import 'package:flutter/material.dart';

import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/availability_slot.dart';
import '../../../theme/app_theme.dart';

class PanditAvailabilityScreen extends StatefulWidget {
  const PanditAvailabilityScreen({super.key});

  @override
  State<PanditAvailabilityScreen> createState() =>
      _PanditAvailabilityScreenState();
}

class _PanditAvailabilityScreenState extends State<PanditAvailabilityScreen> {
  late final List<AvailabilitySlot> _slots;

  @override
  void initState() {
    super.initState();
    _slots = [

      for (final day in const [
        'Monday',
        'Tuesday',
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday',
        'Sunday',
      ])
        ...[
          AvailabilitySlot(day: day, timeRange: '09:00 - 11:00 AM'),
          AvailabilitySlot(day: day, timeRange: '11:00 - 01:00 PM'),
          AvailabilitySlot(day: day, timeRange: '05:00 - 07:00 PM'),
        ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,

        appBar: AppBar(
          title: const Text('My Availability'),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: _slots.length,
          itemBuilder: (_, index) {
            final slot = _slots[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.cardDark.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text(
                        //   slot.day,
                        //   style: textTheme.bodyMedium?.copyWith(
                        //     fontWeight: FontWeight.w600,
                        //   ),
                        // ),

                        Text(
                          slot.day,
                          style: const TextStyle(
                            color: AppColors.textSecondary, // ya koi bhi color
                            // fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 4),
                        Text(
                          slot.timeRange,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: slot.isAvailable,
                    activeColor: AppColors.saffron,
                    onChanged: (value) {
                      setState(() {
                        slot.isAvailable = value;
                      });
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}


