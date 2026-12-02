import 'package:flutter/material.dart';
import 'package:pujasetu1/theme/app_theme.dart';

class ServicesDakshinaEditor extends StatelessWidget {
  final List<String> services;
  final Map<String, double> serviceDakshina;
  final VoidCallback onAddService;
  final Function(String serviceName) onEditDakshina;
  final Function(String serviceName) onRemoveService;

  const ServicesDakshinaEditor({
    super.key,
    required this.services,
    required this.serviceDakshina,
    required this.onAddService,
    required this.onEditDakshina,
    required this.onRemoveService,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.saffron.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(Icons.design_services,
                        color: AppColors.gold, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Services & Pandit Dakshina (${services.length})',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.gold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: onAddService,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.saffron,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.add, color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Add Service',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Tap any ritual chip or edit icon to manually update Pandit Dakshina fee (e.g. Navchandi Yagna ₹11,000).',
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...services.map((serv) {
                final dakshina = serviceDakshina[serv] ?? 1100.0;
                final formattedDakshina = '₹${dakshina.toInt()}';

                return InkWell(
                  onTap: () => onEditDakshina(serv),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.saffron.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: AppColors.saffron.withValues(alpha: 0.6)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$serv ',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.gold.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(8),
                            border:
                                Border.all(color: AppColors.gold, width: 0.8),
                          ),
                          child: Text(
                            formattedDakshina,
                            style: const TextStyle(
                                color: AppColors.gold,
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.edit,
                            size: 14, color: AppColors.gold),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: () => onRemoveService(serv),
                          child: const Icon(Icons.cancel,
                              size: 16, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              ActionChip(
                backgroundColor: Colors.amber.withValues(alpha: 0.15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.amber),
                ),
                avatar: const Icon(Icons.add_circle_outline,
                    color: Colors.amber, size: 18),
                label: const Text(
                  '+ Add Custom Puja Service',
                  style: TextStyle(
                      color: Colors.amber,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                onPressed: onAddService,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
