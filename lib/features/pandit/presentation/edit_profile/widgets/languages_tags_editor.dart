import 'package:flutter/material.dart';
import 'package:pujasetu1/theme/app_theme.dart';

class LanguagesTagsEditor extends StatelessWidget {
  final List<String> languages;
  final List<String> tags;
  final VoidCallback onAddLanguage;
  final Function(String lang) onRemoveLanguage;
  final VoidCallback? onAddTag;
  final Function(String tag)? onRemoveTag;

  const LanguagesTagsEditor({
    super.key,
    required this.languages,
    required this.tags,
    required this.onAddLanguage,
    required this.onRemoveLanguage,
    this.onAddTag,
    this.onRemoveTag,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Languages Spoken',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: AppColors.saffron),
                onPressed: onAddLanguage,
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: languages.map((lang) {
              return Chip(
                backgroundColor: Colors.white10,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                label: Text(lang,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 12)),
                deleteIcon:
                    const Icon(Icons.close, size: 14, color: Colors.white54),
                onDeleted: () => onRemoveLanguage(lang),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
