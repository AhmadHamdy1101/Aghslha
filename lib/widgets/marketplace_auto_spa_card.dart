import 'package:flutter/material.dart';
import '../core/utils/colors.dart';
import '../core/utils/fonts.dart';
import 'status_chip.dart';
import 'primary_button.dart';

class MarketplaceAutoSpaCard extends StatelessWidget {
  final String title;
  final double rating;
  final int reviewCount;
  final String distance;
  final String status;
  final String description;
  final String nextTime;
  final String priceFrom;
  final VoidCallback? onViewDetails;
  final VoidCallback? onFavoriteToggle;
  final bool isFavorite;

  const MarketplaceAutoSpaCard({
    Key? key,
    this.title = 'Nile Shine Auto Spa',
    this.rating = 4.9,
    this.reviewCount = 342,
    this.distance = '0.8 km',
    this.status = 'Open',
    this.description = 'Foam Wash, Interior, Steam, Ceramic',
    this.nextTime = 'Next: 2:15 PM (3/4 bays free)',
    this.priceFrom = 'From EGP 180',
    this.onViewDetails,
    this.onFavoriteToggle,
    this.isFavorite = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grayBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppFonts.titleLarge.copyWith(fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? AppColors.errorAlert : AppColors.disabledText,
                ),
                onPressed: onFavoriteToggle,
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 16),
              const SizedBox(width: 4),
              Text(
                '$rating ($reviewCount)',
                style: AppFonts.captionSemiBold,
              ),
              const Text(' • ', style: TextStyle(color: AppColors.disabledText)),
              Text(distance, style: AppFonts.captionSemiBold),
              const Text(' • ', style: TextStyle(color: AppColors.disabledText)),
              const StatusChip(
                label: 'Open',
                type: ChipType.baysFree,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: AppFonts.bodyMedium.copyWith(color: Colors.grey[600]),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: AppColors.grayBorder),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nextTime,
                    style: AppFonts.captionSemiBold.copyWith(color: AppColors.freshGreen),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    priceFrom,
                    style: AppFonts.titleLarge.copyWith(
                      fontSize: 16,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              PrimaryButton(
                text: 'View Details',
                onPressed: onViewDetails,
                height: 36,
                variant: ButtonVariant.primaryCTA,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
