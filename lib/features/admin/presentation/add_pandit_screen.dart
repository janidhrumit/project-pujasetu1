import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/pandit.dart';
import '../../../theme/app_theme.dart';
import '../../user/providers/user_providers.dart';

class AddPanditScreen extends ConsumerStatefulWidget {
  const AddPanditScreen({super.key});

  @override
  ConsumerState<AddPanditScreen> createState() => _AddPanditScreenState();
}

class _AddPanditScreenState extends ConsumerState<AddPanditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();
  final _languagesController = TextEditingController(text: 'Hindi, Sanskrit');
  final _servicesController = TextEditingController(text: 'Puja, Marriage');
  final _tagsController = TextEditingController(text: 'Calm, Punctual');
  
  String _selectedPhoto = 'assets/images/pandit1.JPG';
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _languagesController.dispose();
    _servicesController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final panditService = ref.read(panditServiceProvider);
      
      // Parse lists
      final languages = _languagesController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      final services = _servicesController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      final tags = _tagsController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();

      final Map<String, double> serviceDakshina = {};
      for (final serv in services) {
        if (serv.toLowerCase().contains('navchandi') || serv.toLowerCase().contains('murti')) {
          serviceDakshina[serv] = 11000.0;
        } else if (serv.toLowerCase().contains('marriage')) {
          serviceDakshina[serv] = 15000.0;
        } else {
          serviceDakshina[serv] = 3100.0;
        }
      }

      final pandit = Pandit(
        id: '', // Generated dynamically in the service/Firestore
        name: _nameController.text.trim(),
        photoAsset: _selectedPhoto,
        phone: _phoneController.text.trim(),
        bio: _bioController.text.trim(),
        languages: languages,
        services: services,
        tags: tags,
        serviceDakshina: serviceDakshina,
      );

      await panditService.createPandit(pandit);

      // Invalidate the pandits provider to reload the list
      ref.invalidate(panditListProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pandit profile added successfully!')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding Pandit: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Add Pandit'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.cardDark.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create Pandit Profile',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      hintText: 'e.g. Pandit Rameshbhai Vyas',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Enter name' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone',
                      hintText: 'e.g. +91 98765 43210',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Enter phone number' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _bioController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Bio',
                      hintText: 'Describe experience, expertise, etc.',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Enter bio' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _languagesController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Languages (comma separated)',
                      hintText: 'e.g. Hindi, Sanskrit, Gujarati',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Enter at least one language' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _servicesController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Services (comma separated)',
                      hintText: 'e.g. Puja, Marriage, Vastu',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Enter at least one service' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _tagsController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Tags (comma separated)',
                      hintText: 'e.g. Calm, Punctual, Experienced',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty ? 'Enter tags' : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    dropdownColor: AppColors.cardDark,
                    style: const TextStyle(color: Colors.white70),
                    decoration: const InputDecoration(
                      labelText: 'Select Profile Photo',
                    ),
                    value: _selectedPhoto,
                    items: const [
                      DropdownMenuItem(
                        value: 'assets/images/pandit1.JPG',
                        child: Text('Profile Photo 1'),
                      ),
                      DropdownMenuItem(
                        value: 'assets/images/pandit2.JPG',
                        child: Text('Profile Photo 2'),
                      ),
                      DropdownMenuItem(
                        value: 'assets/images/pandit3.JPG',
                        child: Text('Profile Photo 3'),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedPhoto = val);
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Add Pandit',
                    isLoading: _isLoading,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
