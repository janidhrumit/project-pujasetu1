import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/whatsapp_alert.dart';
import '../../../theme/app_theme.dart';
import '../providers/whatsapp_providers.dart';

class WhatsAppAlertsHistoryScreen extends ConsumerWidget {
  const WhatsAppAlertsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alertsAsync = ref.watch(whatsAppAlertsListProvider);
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('WhatsApp Booking Alerts'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => ref.invalidate(whatsAppAlertsListProvider),
            ),
          ],
        ),
        body: alertsAsync.when(
          data: (alerts) {
            if (alerts.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.mark_chat_read_outlined,
                          size: 64, color: Colors.greenAccent),
                      const SizedBox(height: 16),
                      Text(
                        'No WhatsApp alerts yet.',
                        style: textTheme.titleMedium?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Whenever a Puja is booked, confirmed, or has an upcoming Muhurat, automated WhatsApp messages are safely dispatched and recorded here.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: alerts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final alert = alerts[index];
                return _WhatsAppAlertTile(alert: alert);
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.saffron),
          ),
          error: (e, st) => Center(
            child: Text(
              'Failed to load WhatsApp alerts: $e',
              style: const TextStyle(color: Colors.redAccent),
            ),
          ),
        ),
      ),
    );
  }
}

class _WhatsAppAlertTile extends StatelessWidget {
  final WhatsAppAlert alert;

  const _WhatsAppAlertTile({required this.alert});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.green.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chat, color: Colors.greenAccent, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert.notificationType.displayName,
                      style: textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'To: ${alert.recipientName} (${alert.recipientPhone})',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.gold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  alert.status.iconSymbol,
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              alert.message,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12.5,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Template: ${alert.templateName}',
                style: const TextStyle(color: Colors.white38, fontSize: 11),
              ),
              if (alert.sentAt != null)
                Text(
                  '${alert.sentAt!.day}/${alert.sentAt!.month}/${alert.sentAt!.year} ${alert.sentAt!.hour.toString().padLeft(2, '0')}:${alert.sentAt!.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
