import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/features/home/presentation/pages/home_dashboard_page.dart';
import 'package:a8slha/widgets/phone_input.dart';
import 'package:a8slha/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'verification_otp_page.dart';

class LoginAuthPage extends StatefulWidget {
  const LoginAuthPage({Key? key}) : super(key: key);

  @override
  State<LoginAuthPage> createState() => _LoginAuthPageState();
}

class _LoginAuthPageState extends State<LoginAuthPage> {
  final TextEditingController _phoneController = TextEditingController(text: '100 555 0192');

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
                  Row(
                    children: [
                      const Icon(Icons.water_drop, color: AppColors.primaryBlue, size: 28),
                      const SizedBox(width: 8),
                      Text(
                        'اغسلها ',
                        style: AppFonts.cairoBold16.copyWith(color: AppColors.freshGreen),
                      ),
                      Text(
                        'AGHSELHA |',
                        style: AppFonts.titleLarge.copyWith(color: AppColors.primaryBlue, fontSize: 16),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.grayBorder),
                    ),
                    child: Text(
                      'عربي',
                      style: AppFonts.cairoMedium14.copyWith(color: AppColors.primaryBlue, fontSize: 13),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.06),

              // Title & Subtitle
              Text(
                'Welcome back',
                style: AppFonts.displayMobile.copyWith(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your Egyptian mobile number to sign in or create an account.',
                style: AppFonts.bodyMedium.copyWith(color: Colors.grey[600], height: 1.4),
              ),
              SizedBox(height: size.height * 0.04),

              // Phone Input Section
              Text(
                'Mobile Number',
                style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              PhoneInput(controller: _phoneController),
              const SizedBox(height: 8),
              Text(
                'We will send a 4-digit OTP via SMS or WhatsApp.',
                style: AppFonts.captionSemiBold.copyWith(color: Colors.grey[500], fontSize: 11),
              ),
              SizedBox(height: size.height * 0.04),

              // Continue Button
              PrimaryButton(
                text: 'Continue with Phone',
                width: double.infinity,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const VerificationOtpPage()),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Or Divider
              Row(
                children: [
                  const Expanded(child: Divider(color: AppColors.grayBorder)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('or', style: AppFonts.captionSemiBold.copyWith(color: AppColors.disabledText)),
                  ),
                  const Expanded(child: Divider(color: AppColors.grayBorder)),
                ],
              ),
              const SizedBox(height: 24),

              // Browse as Guest
              PrimaryButton(
                text: 'Browse as Guest',
                variant: ButtonVariant.secondary,
                width: double.infinity,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeDashboardPage()),
                  );
                },
              ),
              SizedBox(height: size.height * 0.1),

              // Terms Footer
              Center(
                child: Text(
                  'By continuing, you agree to AGHSELHA\'s Terms & Privacy Policy.',
                  textAlign: TextAlign.center,
                  style: AppFonts.captionSemiBold.copyWith(color: Colors.grey[500], fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
