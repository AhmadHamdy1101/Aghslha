import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/widgets/app_bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class HomeDashboardPage extends StatefulWidget {
  const HomeDashboardPage({Key? key}) : super(key: key);

  @override
  State<HomeDashboardPage> createState() => _HomeDashboardPageState();
}

class _HomeDashboardPageState extends State<HomeDashboardPage> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();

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
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
                vertical: isTablet ? 24 : 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: isTablet ? 50 : 44,
                              height: isTablet ? 50 : 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.lightMint,
                                border: Border.all(color: AppColors.primaryBlue, width: 1.5),
                              ),
                              child: const ClipOval(
                                child: Icon(Icons.person, color: AppColors.primaryBlue, size: 26),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Good afternoon, Karim',
                                    style: AppFonts.captionSemiBold.copyWith(
                                      color: Colors.grey[600],
                                      fontSize: isTablet ? 13 : 12,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on, color: AppColors.primaryBlue, size: 14),
                                      const SizedBox(width: 2),
                                      Flexible(
                                        child: Text(
                                          'New Cairo – Fifth Settlement',
                                          style: AppFonts.titleLarge.copyWith(
                                            fontSize: isTablet ? 15 : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const Icon(Icons.keyboard_arrow_down, color: AppColors.darkText, size: 18),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isTablet ? 16 : 12,
                              vertical: isTablet ? 8 : 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceWhite,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.grayBorder),
                            ),
                            child: Text(
                              'عربي',
                              style: AppFonts.cairoMedium14.copyWith(
                                color: AppColors.primaryBlue,
                                fontSize: isTablet ? 13 : 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceWhite,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.grayBorder),
                                ),
                                child: const Icon(Icons.notifications_none, color: AppColors.darkText, size: 20),
                              ),
                              Positioned(
                                right: 8,
                                top: 8,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.accentOrange,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: isTablet ? 24 : 16),

                  // Search Bar
                  TextField(
                    controller: _searchController,
                    style: AppFonts.bodyMedium,
                    decoration: InputDecoration(
                      hintText: 'Search for car washes or services',
                      hintStyle: AppFonts.bodyMedium.copyWith(color: AppColors.disabledText),
                      prefixIcon: const Icon(Icons.search, color: AppColors.darkText, size: 20),
                      filled: true,
                      fillColor: AppColors.surfaceWhite,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: isTablet ? 16 : 12,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppColors.grayBorder, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
                      ),
                    ),
                  ),
                  SizedBox(height: isTablet ? 24 : 16),

                  // Hero Promo Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isTablet ? 24 : 20),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryBlue.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.accentOrange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '🏷️ 25% OFF First Booking',
                            style: AppFonts.captionSemiBold.copyWith(color: Colors.white, fontSize: 11),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '14 Car Washes Open\nNear Fifth Settlement',
                          style: AppFonts.headlineLarge.copyWith(
                            color: Colors.white,
                            fontSize: isTablet ? 26 : 20,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Compare prices, ratings & live washing bay slots before you drive.',
                          style: AppFonts.bodyMedium.copyWith(color: Colors.white70, fontSize: isTablet ? 14 : 13),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.search, color: AppColors.primaryBlue, size: 18),
                          label: Text(
                            'Find a Car Wash',
                            style: AppFonts.titleLarge.copyWith(
                              color: AppColors.primaryBlue,
                              fontSize: isTablet ? 15 : 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.surfaceWhite,
                            foregroundColor: AppColors.primaryBlue,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: isTablet ? 24 : 20,
                              vertical: isTablet ? 14 : 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: isTablet ? 32 : 24),

                  // Popular Car Wash Services Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Popular Car Wash Services',
                        style: AppFonts.titleLarge.copyWith(
                          fontSize: isTablet ? 18 : 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Compare prices',
                          style: AppFonts.captionSemiBold.copyWith(
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Services Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: _serviceItem('Foam', Icons.local_car_wash, AppColors.primaryBlue)),
                      const SizedBox(width: 8),
                      Expanded(child: _serviceItem('Interior', Icons.airline_seat_recline_normal, AppColors.freshGreen)),
                      const SizedBox(width: 8),
                      Expanded(child: _serviceItem('Steam', Icons.cloud, AppColors.primaryBlue)),
                      const SizedBox(width: 8),
                      Expanded(child: _serviceItem('Ceramic', Icons.shield, AppColors.accentOrange)),
                    ],
                  ),
                  SizedBox(height: isTablet ? 32 : 24),

                  // Nearby in Fifth Settlement Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nearby in Fifth Settlement',
                              style: AppFonts.titleLarge.copyWith(
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Illustrative sample marketplace partners',
                              style: AppFonts.captionSemiBold.copyWith(color: Colors.grey[500], fontSize: 11),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See all 14',
                          style: AppFonts.captionSemiBold.copyWith(
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Marketplace Card 1
                  _marketplaceCard(
                    title: 'Nile Shine Auto Spa',
                    rating: '4.9',
                    reviews: '342',
                    address: 'South 90th St • 0.8 km away',
                    nextSlot: 'Today 2:15 PM',
                    price: 'From EGP 180',
                    bays: 'Open • 3/4 bays free',
                    discount: '20% OFF',
                    iconColor: AppColors.freshGreen,
                    isTablet: isTablet,
                  ),
                  const SizedBox(height: 16),

                  // Marketplace Card 2
                  _marketplaceCard(
                    title: 'Cairo Foam Station',
                    rating: '4.7',
                    reviews: '218',
                    address: 'Point 90 Mall • 1.4 km away',
                    nextSlot: 'Today 2:30 PM',
                    price: 'From EGP 150',
                    bays: 'Open • 2/3 bays free',
                    discount: null,
                    iconColor: AppColors.freshGreen,
                    isTablet: isTablet,
                  ),
                  SizedBox(height: isTablet ? 32 : 24),

                  // AGHSELHA Care Store Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AGHSELHA Care Store',
                              style: AppFonts.titleLarge.copyWith(
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Home delivery across Cairo & Giza',
                              style: AppFonts.captionSemiBold.copyWith(color: Colors.grey[500], fontSize: 11),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Shop all',
                          style: AppFonts.captionSemiBold.copyWith(
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Store Products Row
                  Row(
                    children: [
                      Expanded(
                        child: _storeProductCard('Snow Foam 1L', 'EGP 240', Icons.cleaning_services, isTablet),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _storeProductCard('Microfiber (3pk)', 'EGP 195', Icons.dry_cleaning, isTablet),
                      ),
                    ],
                  ),
                  SizedBox(height: isTablet ? 32 : 24),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _serviceItem(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grayBorder),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontSize: 11),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _marketplaceCard({
    required String title,
    required String rating,
    required String reviews,
    required String address,
    required String nextSlot,
    required String price,
    required String bays,
    String? discount,
    required Color iconColor,
    required bool isTablet,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.grayBorder),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: isTablet ? 160 : 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.lightBlueBg,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: const Center(
                  child: Icon(Icons.car_repair, size: 48, color: AppColors.primaryBlue),
                ),
              ),
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.lightMint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    bays,
                    style: AppFonts.captionSemiBold.copyWith(color: AppColors.greenDeep, fontSize: 11),
                  ),
                ),
              ),
              if (discount != null)
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentOrange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      discount,
                      style: AppFonts.captionSemiBold.copyWith(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(isTablet ? 20 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: AppFonts.titleLarge.copyWith(
                          fontSize: isTablet ? 18 : 16,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text('$rating ($reviews)', style: AppFonts.captionSemiBold),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(address, style: AppFonts.captionSemiBold.copyWith(color: Colors.grey[600], fontSize: 12)),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(height: 1, color: AppColors.grayBorder),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Next slot: $nextSlot',
                            style: AppFonts.captionSemiBold.copyWith(color: AppColors.freshGreen, fontSize: 11),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            price,
                            style: AppFonts.titleLarge.copyWith(
                              color: AppColors.primaryBlue,
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: EdgeInsets.symmetric(horizontal: isTablet ? 20 : 16, vertical: 8),
                      ),
                      child: Text('View Details', style: AppFonts.captionSemiBold.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _storeProductCard(String name, String price, IconData icon, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 16 : 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grayBorder),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: isTablet ? 120 : 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.lightBlueBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(icon, size: 40, color: AppColors.primaryBlue),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            style: AppFonts.titleLarge.copyWith(fontSize: isTablet ? 16 : 14, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  price,
                  style: AppFonts.titleLarge.copyWith(
                    color: AppColors.primaryBlue,
                    fontSize: isTablet ? 15 : 14,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.lightMint,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.shopping_cart_outlined, color: AppColors.freshGreen, size: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
