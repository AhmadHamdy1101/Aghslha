import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/features/auth/presentation/pages/login_auth_page.dart';
import 'package:a8slha/widgets/primary_button.dart';
import 'package:a8slha/widgets/status_chip.dart';
import 'package:flutter/material.dart';

class SplashOnboardingPage extends StatefulWidget {
  const SplashOnboardingPage({Key? key}) : super(key: key);

  @override
  State<SplashOnboardingPage> createState() => _SplashOnboardingPageState();
}

class _SplashOnboardingPageState extends State<SplashOnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginAuthPage()),
      );
    }
  }

  void _skipToLast() {
    _pageController.animateToPage(
      3,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height < 700;

    return Scaffold(
      backgroundColor: AppColors.lightBlueBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
                vertical: isSmallScreen ? 8 : 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.darkText),
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    )
                  else
                    Row(
                      children: [
                        Text(
                          'اغسلها ',
                          style: AppFonts.cairoBold16.copyWith(
                            color: AppColors.freshGreen,
                            fontSize: size.width < 360 ? 14 : 16,
                          ),
                        ),
                        Text(
                          'AGHSELHA |',
                          style: AppFonts.titleLarge.copyWith(
                            color: AppColors.primaryBlue,
                            fontSize: size.width < 360 ? 14 : 16,
                          ),
                        ),
                      ],
                    ),

                  // Top Right badges
                  if (_currentPage == 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.lightMint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Cairo & Giza Marketplace',
                        style: AppFonts.captionSemiBold.copyWith(
                          color: AppColors.freshGreen,
                          fontSize: size.width < 360 ? 10 : 11,
                        ),
                      ),
                    )
                  else if (_currentPage == 3)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.lightMint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'AGHSELHA Store',
                        style: AppFonts.captionSemiBold.copyWith(
                          color: AppColors.freshGreen,
                          fontSize: size.width < 360 ? 10 : 11,
                        ),
                      ),
                    )
                  else
                    TextButton(
                      onPressed: _skipToLast,
                      child: Text(
                        'Skip',
                        style: AppFonts.bodyMedium.copyWith(
                          color: AppColors.darkText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // PageView Content
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.08, vertical: size.height * 0.05),
                      child: _buildSplashWelcomeCard(size),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: size.height * 0.02),
                      child: _buildOnboardingPage(
                        size: size,
                        cardChild: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.local_car_wash_rounded, size: size.width * 0.15, color: AppColors.primaryBlue),
                            SizedBox(height: size.height * 0.02),
                            const StatusChip(
                              label: '14 Partners in Fifth Settlement',
                              type: ChipType.nearest,
                            ),
                          ],
                        ),
                        title: 'Discover Nearby Car Washes',
                        description: 'Browse verified independent and partner car washes across Cairo and Giza in one place.',
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: size.height * 0.02),
                      child: _buildOnboardingPage(
                        size: size,
                        cardChild: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _miniSpaItem('Nile Shine Auto Spa', '4.9 ★ • 0.8 km • 3/4 bays free', 'EGP 180'),
                              const SizedBox(height: 12),
                              _miniSpaItem('Cairo Foam Station', '4.7 ★ • 1.1 km • 2/3 bays free', 'EGP 150'),
                            ],
                          ),
                        ),
                        title: 'Compare Prices & Book Your Slot',
                        description: 'Check ratings, distance, and real-time washing bay availability so you never wait in line.',
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: size.height * 0.02),
                      child: _buildOnboardingPage(
                        size: size,
                        cardChild: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: size.width * 0.28,
                              height: size.height * 0.22,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceWhite,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.grayBorder),
                              ),
                              child: const Center(
                                child: Icon(Icons.shopping_bag_outlined, color: AppColors.primaryBlue, size: 32),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Container(
                              width: size.width * 0.28,
                              height: size.height * 0.22,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceWhite,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.grayBorder),
                              ),
                              child: const Center(
                                child: Icon(Icons.cleaning_services_outlined, color: AppColors.freshGreen, size: 32),
                              ),
                            ),
                          ],
                        ),
                        title: 'Shop Car Care Products',
                        description: 'Order shampoos, microfiber towels, and detailing kits from our centralized store with fast Cairo & Giza home delivery.',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Footer (Indicators & CTA)
            Padding(
              padding: EdgeInsets.all(size.width * 0.06),
              child: Column(
                children: [
                  if (_currentPage == 0) ... [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 6,
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        Container(
                          width: 60,
                          height: 6,
                          decoration: BoxDecoration(
                            color: AppColors.grayBorder,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isSmallScreen ? 10 : 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('English', style: AppFonts.bodyMedium.copyWith(fontWeight: FontWeight.bold, color: AppColors.darkText)),
                        const SizedBox(width: 8),
                        const Text('•', style: TextStyle(color: AppColors.disabledText)),
                        const SizedBox(width: 8),
                        Text('العربية', style: AppFonts.cairoMedium14.copyWith(color: AppColors.disabledText)),
                      ],
                    ),
                  ] else ... [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        final isActive = _currentPage - 1 == index;
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isActive ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.primaryBlue : AppColors.grayBorder,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: isSmallScreen ? 12 : 20),
                    PrimaryButton(
                      text: _currentPage == 3 ? 'Get Started' : 'Next →',
                      width: double.infinity,
                      onPressed: _nextPage,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSplashWelcomeCard(Size size) {
    final double iconSize = size.width < 360 ? 90 : 120;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: size.height * 0.05),
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.grayBorder),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
            ],
          ),
          child: Center(
            child: Icon(Icons.water_drop, color: AppColors.primaryBlue, size: iconSize * 0.5),
          ),
        ),
        SizedBox(height: size.height * 0.03),
        Text(
          'AGHSELHA',
          style: AppFonts.displayMobile.copyWith(color: AppColors.primaryBlue, fontSize: size.width < 360 ? 24 : 28),
        ),
        const SizedBox(height: 4),
        Text(
          'اغسلها',
          style: AppFonts.cairoBold22.copyWith(color: AppColors.freshGreen),
        ),
        SizedBox(height: size.height * 0.02),
        Text(
          'Your Car Deserves Better Care.',
          textAlign: TextAlign.center,
          style: AppFonts.bodyMedium.copyWith(color: Colors.grey[600]),
        ),
        SizedBox(height: size.height * 0.04),
        PrimaryButton(
          text: 'Compare & Book 40+ Car Washes',
          variant: ButtonVariant.secondary,
          onPressed: _nextPage,
        ),
        SizedBox(height: size.height * 0.05),
      ],
    );
  }

  Widget _buildOnboardingPage({
    required Size size,
    required Widget cardChild,
    required String title,
    required String description,
  }) {
    final double cardHeight = size.height * 0.35;
    return Column(
      children: [
        SizedBox(height: size.height * 0.02),
        // Illustration Box
        SizedBox(
          height: cardHeight,
          width: double.infinity,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.grayBorder, width: 1),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: cardChild,
          ),
        ),
        SizedBox(height: size.height * 0.04),
        // Text Details
        Column(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppFonts.headlineLarge.copyWith(
                fontSize: size.width < 360 ? 20 : 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: AppFonts.bodyMedium.copyWith(color: Colors.grey[600], height: 1.4),
            ),
          ],
        ),
        SizedBox(height: size.height * 0.05),
      ],
    );
  }

  Widget _miniSpaItem(String name, String details, String price) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grayBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppFonts.titleLarge.copyWith(fontSize: 14), overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(details, style: AppFonts.captionSemiBold.copyWith(color: Colors.grey[600], fontSize: 11), overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(price, style: AppFonts.titleLarge.copyWith(color: AppColors.primaryBlue, fontSize: 14)),
        ],
      ),
    );
  }
}
