import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/features/home/presentation/pages/home_dashboard_page.dart';
import 'package:a8slha/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'add_vehicle_page.dart';

class MyVehiclesPage extends StatelessWidget {
  const MyVehiclesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: AppColors.lightBlueBg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.05,
                    vertical: isTablet ? 20 : 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: AppColors.darkText),
                        onPressed: () => Navigator.pop(context),
                        constraints: const BoxConstraints(),
                        padding: EdgeInsets.zero,
                      ),
                      Text(
                        'My Vehicles',
                        style: AppFonts.titleLarge.copyWith(fontSize: isTablet ? 20 : 18),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeDashboardPage()),
                          );
                        },
                        child: Text(
                          'Skip to Home',
                          style: AppFonts.captionSemiBold.copyWith(color: AppColors.primaryBlue),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isTablet ? 24 : 16),

                // Vehicle List
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
                    children: [
                      _vehicleCard(
                        title: 'Toyota Corolla 2023',
                        details: 'س ط م 482Sedan • Silver • Plate:',
                        isDefault: true,
                        isTablet: isTablet,
                      ),
                      SizedBox(height: isTablet ? 20 : 16),
                      _vehicleCard(
                        title: 'Kia Sportage 2024',
                        details: 'ق أ ب 915SUV • Pearl White • Plate:',
                        isDefault: false,
                        isTablet: isTablet,
                      ),
                    ],
                  ),
                ),

                // Bottom Add Vehicle & Continue to Home Buttons
                Padding(
                  padding: EdgeInsets.all(size.width * 0.06),
                  child: Column(
                    children: [
                      PrimaryButton(
                        text: '+ Add New Vehicle',
                        width: double.infinity,
                        height: isTablet ? 54 : 48,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const AddVehiclePage()),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        text: 'Continue to Dashboard',
                        variant: ButtonVariant.confirmMint,
                        width: double.infinity,
                        height: isTablet ? 54 : 48,
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeDashboardPage()),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _vehicleCard({
    required String title,
    required String details,
    required bool isDefault,
    required bool isTablet,
  }) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDefault ? AppColors.primaryBlue : AppColors.grayBorder,
          width: isDefault ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: isTablet ? 56 : 48,
            height: isTablet ? 56 : 48,
            decoration: BoxDecoration(
              color: AppColors.lightBlueBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.directions_car_rounded, color: AppColors.primaryBlue, size: isTablet ? 28 : 24),
          ),
          SizedBox(width: isTablet ? 20 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: AppFonts.titleLarge.copyWith(
                          fontSize: isTablet ? 18 : 16,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isDefault) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.lightMint,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Default',
                          style: AppFonts.captionSemiBold.copyWith(color: AppColors.freshGreen, fontSize: 10),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  details,
                  style: AppFonts.captionSemiBold.copyWith(
                    color: Colors.grey[600],
                    fontSize: isTablet ? 13 : 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.darkText, size: 20),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
