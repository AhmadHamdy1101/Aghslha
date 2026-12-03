import 'package:flutter/material.dart';
import '../core/utils/colors.dart';
import '../core/utils/fonts.dart';

enum ChipType { nearest, highestRated, baysFree, discount, outOfStock, custom }

class StatusChip extends StatelessWidget {
  final String label;
  final ChipType type;
  final VoidCallback? onTap;

  const StatusChip({
    Key? key,
    required this.label,
    this.type = ChipType.nearest,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    Border? border;

    switch (type) {
      case ChipType.nearest:
        bgColor = AppColors.lightBlueBg;
        textColor = AppColors.primaryBlue;
        break;
      case ChipType.highestRated:
        bgColor = AppColors.lightMint;
        textColor = AppColors.freshGreen;
        break;
      case ChipType.baysFree:
        bgColor = AppColors.lightMint;
        textColor = AppColors.greenDeep;
        break;
      case ChipType.discount:
        bgColor = const Color(0xFFFEF3C7);
        textColor = AppColors.accentOrange;
        break;
      case ChipType.outOfStock:
        bgColor = const Color(0xFFFEE2E2);
        textColor = AppColors.errorAlert;
        break;
      case ChipType.custom:
        bgColor = AppColors.lightBlueBg;
        textColor = AppColors.darkText;
        break;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16),
            border: border,
          ),
          child: Text(
            label,
            style: AppFonts.captionSemiBold.copyWith(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
