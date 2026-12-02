import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../data/repositories/pandit_repository.dart';
import '../../../models/pandit.dart';
import '../../../services/pandit_service.dart';
import '../../../theme/app_theme.dart';
import '../../user/providers/user_providers.dart';
import 'edit_profile/widgets/languages_tags_editor.dart';
import 'edit_profile/widgets/personal_info_form.dart';
import 'edit_profile/widgets/profile_photo_selector.dart';
import 'edit_profile/widgets/services_dakshina_editor.dart';

class EditPanditProfileScreen extends ConsumerStatefulWidget {
  final Pandit? pandit;

  const EditPanditProfileScreen({super.key, this.pandit});

  @override
  ConsumerState<EditPanditProfileScreen> createState() =>
      _EditPanditProfileScreenState();
}

class _EditPanditProfileScreenState
    extends ConsumerState<EditPanditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _locationController;
  late TextEditingController _bioController;
  late TextEditingController _experienceController;
  late TextEditingController _workingHoursController;

  late String _selectedPhoto;
  late List<String> _services;
  late Map<String, double> _serviceDakshina;
  late List<String> _languages;
  late List<String> _tags;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.pandit ?? PanditService.defaultPandits.first;

    _nameController = TextEditingController(text: p.name);
    _phoneController = TextEditingController(text: p.phone);
    _emailController = TextEditingController(text: 'pandit@pujasetu.com');
    _locationController = TextEditingController(text: 'Bhavnagar, Gujarat');
    _bioController = TextEditingController(text: p.bio);
    _experienceController = TextEditingController(text: '15 Years');
    _workingHoursController =
        TextEditingController(text: '08:00 AM - 08:00 PM');

    _selectedPhoto = p.photoAsset.isNotEmpty
        ? p.photoAsset
        : 'assets/images/pandit1.JPG';
    _services = List.from(p.services);
    _serviceDakshina = Map.from(p.serviceDakshina);
    for (final serv in _services) {
      if (!_serviceDakshina.containsKey(serv)) {
        _serviceDakshina[serv] = p.getDakshina(serv);
      }
    }
    _languages = List.from(p.languages);
    _tags = List.from(p.tags);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    _experienceController.dispose();
    _workingHoursController.dispose();
    super.dispose();
  }

  void _addServiceDialog() {
    final serviceTextController = TextEditingController();
    final dakshinaTextController = TextEditingController(text: '3100');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.saffron, width: 1.5),
        ),
        title: const Row(
          children: [
            Icon(Icons.add_circle, color: AppColors.saffron),
            SizedBox(width: 10),
            Text('Add Available Service',
                style: TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: serviceTextController,
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Service / Ritual Name',
                hintText: 'e.g. Navchandi Yagna, Randal Puja...',
                hintStyle:
                    const TextStyle(color: Colors.white38, fontSize: 13),
                filled: true,
                fillColor: Colors.black26,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.saffron),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dakshinaTextController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Pandit Dakshina (₹)',
                hintText: 'e.g. 11000',
                prefixText: '₹ ',
                prefixStyle: const TextStyle(
                    color: AppColors.gold, fontWeight: FontWeight.bold),
                filled: true,
                fillColor: Colors.black26,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.saffron),
                ),
              ),
            ),
          ],
        ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white60)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.saffron,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final newService = serviceTextController.text.trim();
              final dakshinaVal =
                  double.tryParse(dakshinaTextController.text.trim()) ?? 3100.0;
              if (newService.isNotEmpty && !_services.contains(newService)) {
                setState(() {
                  _services.add(newService);
                  _serviceDakshina[newService] = dakshinaVal;
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add Service'),
          ),
        ],
      ),
    );
  }

  void _editDakshinaDialog(String serviceName) {
    final currentDakshina = _serviceDakshina[serviceName] ??
        (widget.pandit?.getDakshina(serviceName) ?? 1100.0);
    final dakshinaTextController =
        TextEditingController(text: currentDakshina.toInt().toString());

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.gold, width: 1.5),
        ),
        title: Row(
          children: [
            const Icon(Icons.edit_note, color: AppColors.gold),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Update Dakshina for $serviceName',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter the Pandit Dakshina fee (in ₹) for performing this ritual:',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: dakshinaTextController,
              keyboardType: TextInputType.number,
              autofocus: true,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
              decoration: InputDecoration(
                labelText: 'Pandit Dakshina (₹)',
                hintText: 'e.g. 11000',
                prefixText: '₹ ',
                prefixStyle: const TextStyle(
                    color: AppColors.gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
                filled: true,
                fillColor: Colors.black26,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.gold),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white60)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              final newDakshina =
                  double.tryParse(dakshinaTextController.text.trim()) ??
                      currentDakshina;
              setState(() {
                _serviceDakshina[serviceName] = newDakshina;
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.saffron,
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    'Updated $serviceName Dakshina to ₹${newDakshina.toInt()}',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
            child: const Text('Save Dakshina',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _addLanguageDialog() {
    final langController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.saffron, width: 1.5),
        ),
        title: const Text('Add Spoken Language',
            style: TextStyle(color: Colors.white, fontSize: 16)),
        content: TextField(
          controller: langController,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: 'Language Name',
            hintText: 'e.g. Sanskrit, Gujarati, Hindi...',
            filled: true,
            fillColor: Colors.black26,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.saffron),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white60)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.saffron,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final lang = langController.text.trim();
              if (lang.isNotEmpty && !_languages.contains(lang)) {
                setState(() => _languages.add(lang));
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final p = widget.pandit ?? PanditService.defaultPandits.first;

      final updatedPandit = Pandit(
        id: p.id,
        name: _nameController.text.trim(),
        photoAsset: _selectedPhoto,
        phone: _phoneController.text.trim(),
        bio: _bioController.text.trim(),
        languages: _languages,
        services: _services,
        tags: _tags,
        serviceDakshina: _serviceDakshina,
      );

      final repo = ref.read(panditRepositoryProvider);
      final result = await repo.updatePanditProfile(updatedPandit);

      ref.invalidate(panditListProvider);

      if (mounted) {
        result.when(
          success: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: AppColors.saffron,
                behavior: SnackBarBehavior.floating,
                content: const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.white),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Profile & Dakshina updated successfully',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
            context.pop();
          },
          failure: (err) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error updating profile: ${err.message}')),
            );
          },
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Edit Pandit Profile'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 1. PHOTO SELECTOR
                ProfilePhotoSelector(
                  selectedPhoto: _selectedPhoto,
                  onPhotoChanged: (newPhoto) =>
                      setState(() => _selectedPhoto = newPhoto),
                ),

                const SizedBox(height: 20),

                /// 2. PERSONAL INFORMATION
                PersonalInfoForm(
                  nameController: _nameController,
                  phoneController: _phoneController,
                  emailController: _emailController,
                  locationController: _locationController,
                  bioController: _bioController,
                  experienceController: _experienceController,
                  workingHoursController: _workingHoursController,
                ),

                const SizedBox(height: 20),

                /// 3. SERVICES & DAKSHINA
                ServicesDakshinaEditor(
                  services: _services,
                  serviceDakshina: _serviceDakshina,
                  onAddService: _addServiceDialog,
                  onEditDakshina: _editDakshinaDialog,
                  onRemoveService: (serv) {
                    setState(() {
                      _services.remove(serv);
                      _serviceDakshina.remove(serv);
                    });
                  },
                ),

                const SizedBox(height: 20),

                /// 4. LANGUAGES & TAGS
                LanguagesTagsEditor(
                  languages: _languages,
                  tags: _tags,
                  onAddLanguage: _addLanguageDialog,
                  onRemoveLanguage: (lang) =>
                      setState(() => _languages.remove(lang)),
                ),

                const SizedBox(height: 28),

                /// 5. SAVE BUTTON
                PrimaryButton(
                  label: 'Save Changes',
                  isLoading: _isSaving,
                  onPressed: _saveChanges,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
