import 'package:flutter/material.dart';
import '../../models/puja_samagri.dart';
import '../../theme/app_theme.dart';

class PujaSamagriChecklistWidget extends StatefulWidget {
  final List<SamagriItem> items;
  final String serviceName;
  final bool readOnly;
  final Function(List<SamagriItem> updatedItems)? onChanged;

  const PujaSamagriChecklistWidget({
    super.key,
    required this.items,
    required this.serviceName,
    this.readOnly = false,
    this.onChanged,
  });

  @override
  State<PujaSamagriChecklistWidget> createState() => _PujaSamagriChecklistWidgetState();
}

class _PujaSamagriChecklistWidgetState extends State<PujaSamagriChecklistWidget> {
  late List<SamagriItem> _items;

  @override
  void initState() {
    super.initState();
    _items = widget.items.map((i) => i.copyWith()).toList();
  }

  @override
  void didUpdateWidget(covariant PujaSamagriChecklistWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items || oldWidget.serviceName != widget.serviceName) {
      setState(() {
        _items = widget.items.map((i) => i.copyWith()).toList();
      });
    }
  }

  int get _checkedCount => _items.where((i) => i.isChecked).length;
  double get _progress => _items.isEmpty ? 0 : _checkedCount / _items.length;

  void _toggleItem(int index) {
    if (widget.readOnly) return;
    setState(() {
      _items[index].isChecked = !_items[index].isChecked;
    });
    if (widget.onChanged != null) {
      widget.onChanged!(_items);
    }
  }

  void _toggleAll(bool selectAll) {
    if (widget.readOnly) return;
    setState(() {
      for (var item in _items) {
        item.isChecked = selectAll;
      }
    });
    if (widget.onChanged != null) {
      widget.onChanged!(_items);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Group items by category
    final Map<String, List<int>> categorizedIndices = {};
    for (int i = 0; i < _items.length; i++) {
      final cat = _items[i].category;
      categorizedIndices.putIfAbsent(cat, () => []).add(i);
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.saffron.withValues(alpha: 0.4), width: 1.2),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              const Icon(Icons.inventory_2_outlined, color: AppColors.saffron, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Puja Samagri Checklist (${widget.serviceName})',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              if (!widget.readOnly) ...[
                TextButton(
                  onPressed: () => _toggleAll(_checkedCount < _items.length),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    _checkedCount == _items.length ? 'Reset All' : 'Select All',
                    style: const TextStyle(color: AppColors.saffron, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ],
          ),

          const SizedBox(height: 10),

          // Progress Bar Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Items Prepared: $_checkedCount / ${_items.length}',
                style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
              ),
              Text(
                '${(_progress * 100).toInt()}%',
                style: const TextStyle(color: AppColors.saffron, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Progress Indicator
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _progress,
              minHeight: 6,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.saffron),
            ),
          ),

          const SizedBox(height: 14),

          // Categorized Checklist List
          ...categorizedIndices.entries.map((entry) {
            final categoryName = entry.key;
            final itemIndices = entry.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 4),
                  child: Text(
                    categoryName.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.saffron,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                ...itemIndices.map((idx) {
                  final item = _items[idx];
                  return InkWell(
                    onTap: () => _toggleItem(idx),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                      child: Row(
                        children: [
                          Icon(
                            item.isChecked ? Icons.check_circle : Icons.circle_outlined,
                            color: item.isChecked ? Colors.greenAccent : Colors.white38,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item.name,
                              style: TextStyle(
                                color: item.isChecked ? Colors.white54 : Colors.white,
                                fontSize: 13,
                                decoration: item.isChecked ? TextDecoration.lineThrough : null,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.quantity,
                              style: const TextStyle(
                                color: AppColors.saffron,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const Divider(color: Colors.white10, height: 16),
              ],
            );
          }),
        ],
      ),
    );
  }
}
