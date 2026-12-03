import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'my_vehicles_page.dart';

class ProfileSetupPage extends StatefulWidget {
  const ProfileSetupPage({Key? key}) : super(key: key);

  @override
  State<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends State<ProfileSetupPage> {
  final TextEditingController _nameController = TextEditingController(text: 'Karim Mansour');
  final TextEditingController _emailController = TextEditingController(text: 'karim@example.com');
  String _selectedArea = 'New Cairo – Fifth Settlement';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.lightBlueBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(size.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.darkText),
                    onPressed: () => Navigator.pop(context),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                  Text(
                    'Profile Setup',
                    style: AppFonts.titleLarge.copyWith(fontSize: 16),
                  ),
                  const SizedBox(width: 24),
                ],
              ),
              SizedBox(height: size.height * 0.04),

              // Title & Subtitle
              Text(
                'Complete your profile',
                style: AppFonts.displayMobile.copyWith(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'So car wash branches and delivery couriers know who to greet.',
                style: AppFonts.bodyMedium.copyWith(color: Colors.grey[600], height: 1.4),
              ),
              SizedBox(height: size.height * 0.04),

              // Full Name Field
              Text(
                'Full Name',
                style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                style: AppFonts.bodyMedium,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surfaceWhite,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.grayBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Email Field
              Text(
                'Email (Optional)',
                style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                style: AppFonts.bodyMedium,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surfaceWhite,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.grayBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Primary Area PopupMenuButton
              Text(
                'Primary Area',
                style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              PopupMenuButton<String>(
                initialValue: _selectedArea,
                onSelected: (String newValue) {
                  setState(() {
                    _selectedArea = newValue;
                  });
                },
                itemBuilder: (BuildContext context) {
                  return <String>[
                    'New Cairo – Fifth Settlement',
                    'Maadi',
                    'Nasr City',
                    'Zamalek / Mohandessin',
                  ].map((String value) {
                    return PopupMenuItem<String>(
                      value: value,
                      child: Text(value, style: AppFonts.bodyMedium),
                    );
                  }).toList();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.grayBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_selectedArea, style: AppFonts.bodyMedium),
                      const Icon(Icons.keyboard_arrow_down, color: AppColors.darkText),
                    ],
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.06),

              // Create Account Button
              PrimaryButton(
                text: 'Create Account',
                width: double.infinity,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MyVehiclesPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
