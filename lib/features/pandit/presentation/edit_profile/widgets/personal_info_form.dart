import 'package:flutter/material.dart';
import 'package:pujasetu1/theme/app_theme.dart';

class PersonalInfoForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController locationController;
  final TextEditingController bioController;
  final TextEditingController experienceController;
  final TextEditingController workingHoursController;

  const PersonalInfoForm({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.emailController,
    required this.locationController,
    required this.bioController,
    required this.experienceController,
    required this.workingHoursController,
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
          Text(
            'Personal Information',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: nameController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Pandit Name',
              hintText: 'e.g. Pandit Yogeshbhai Jani',
              prefixIcon: Icon(Icons.person, color: AppColors.saffron),
            ),
            validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter name' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: phoneController,
            style: const TextStyle(color: Colors.white),
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Mobile Number',
              hintText: '+91 98765 43210',
              prefixIcon: Icon(Icons.phone, color: AppColors.saffron),
            ),
            validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter phone number' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: emailController,
            style: const TextStyle(color: Colors.white),
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email Address',
              hintText: 'pandit@pujasetu.com',
              prefixIcon: Icon(Icons.email, color: AppColors.saffron),
            ),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: locationController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'City / Location',
              hintText: 'Bhavnagar, Gujarat',
              prefixIcon: Icon(Icons.location_on, color: AppColors.saffron),
            ),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: bioController,
            style: const TextStyle(color: Colors.white),
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'About / Bio',
              hintText: 'Describe experience, expertise, mantras...',
              prefixIcon: Icon(Icons.description, color: AppColors.saffron),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: experienceController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Experience',
                    hintText: '15 Years',
                    prefixIcon: Icon(Icons.workspace_premium,
                        color: AppColors.saffron),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: workingHoursController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Working Hours',
                    hintText: '08:00 AM - 08:00 PM',
                    prefixIcon:
                        Icon(Icons.access_time, color: AppColors.saffron),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
