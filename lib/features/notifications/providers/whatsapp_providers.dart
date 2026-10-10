import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/whatsapp_repository.dart';
import '../../../models/whatsapp_alert.dart';
import '../../auth/providers/auth_providers.dart';

final whatsAppAlertsListProvider = FutureProvider<List<WhatsAppAlert>>((ref) async {
  final user = ref.watch(authControllerProvider).user;
  final repo = ref.watch(whatsAppRepositoryProvider);
  final result = await repo.getAlertLogs(recipientId: user?.id);
  return result.dataOrNull ?? [];
});
