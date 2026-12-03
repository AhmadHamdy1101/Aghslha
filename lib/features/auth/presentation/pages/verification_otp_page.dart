import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'profile_setup_page.dart';

class VerificationOtpPage extends StatelessWidget {
  const VerificationOtpPage({Key? key}) : super(key: key);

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
                    'Verification',
                    style: AppFonts.titleLarge.copyWith(fontSize: 16),
                  ),
                  const SizedBox(width: 24),
                ],
              ),
              SizedBox(height: size.height * 0.06),

              // Title & Subtitle
              Text(
                'Enter 4-digit code',
                style: AppFonts.displayMobile.copyWith(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'Sent to +20 100 555 0192.',
                    style: AppFonts.bodyMedium.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(width: 4),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      'Change',
                      style: AppFonts.bodyMedium.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.05),

              // OTP Boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _otpBox('4'),
                  _otpBox('8'),
                  _otpBox('2'),
                  _otpBox('6'),
                ],
              ),
              SizedBox(height: size.height * 0.04),

              // Resend timers
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Resend code in 00:42',
                    style: AppFonts.captionSemiBold.copyWith(color: AppColors.disabledText),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      'Resend via WhatsApp',
                      style: AppFonts.captionSemiBold.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.06),

              // Verify Button
              PrimaryButton(
                text: 'Verify & Continue',
                width: double.infinity,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileSetupPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _otpBox(String digit) {
    return Container(
      width: 70,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryBlue, width: 1.5),
      ),
      child: Text(
        digit,
        style: AppFonts.displayMobile.copyWith(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
      ),
    );
  }
}
