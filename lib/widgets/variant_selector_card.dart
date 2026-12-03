import 'package:flutter/material.dart';
import '../core/utils/colors.dart';
import '../core/utils/fonts.dart';

class VariantItem {
  final String size;
  final String price;
  final String status;
  final bool isAvailable;

  const VariantItem({
    required this.size,
    required this.price,
    required this.status,
    required this.isAvailable,
  });
}

class VariantSelectorCard extends StatelessWidget {
  final String title;
  final String sku;
  final List<VariantItem> variants;
  final int selectedIndex;
  final ValueChanged<int> onVariantSelected;

  const VariantSelectorCard({
    Key? key,
    this.title = 'Select Size / Choose Variant',
    this.sku = 'SKU: AGH-SHM-1000',
    this.variants = const [
      VariantItem(size: '500 ml', price: 'EGP 145', status: 'In Stock', isAvailable: true),
      VariantItem(size: '1 Liter', price: 'EGP 240', status: '9 left', isAvailable: true),
      VariantItem(size: '5 Liters', price: 'EGP 890', status: 'Out of Stock', isAvailable: false),
    ],
    this.selectedIndex = 1,
    required this.onVariantSelected,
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
                style: AppFonts.titleLarge.copyWith(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                sku,
                style: AppFonts.captionSemiBold.copyWith(color: AppColors.disabledText, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(variants.length, (index) {
              final variant = variants[index];
              final isSelected = index == selectedIndex;

              return Expanded(
                child: GestureDetector(
                  onTap: variant.isAvailable ? () => onVariantSelected(index) : null,
                  child: Container(
                    margin: EdgeInsets.only(right: index < variants.length - 1 ? 8 : 0),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: variant.isAvailable ? AppColors.surfaceWhite : const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryBlue
                            : AppColors.grayBorder,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          variant.size,
                          style: AppFonts.captionSemiBold.copyWith(
                            color: variant.isAvailable ? AppColors.darkText : AppColors.disabledText,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          variant.price,
                          style: AppFonts.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                            color: variant.isAvailable ? AppColors.primaryBlue : AppColors.disabledText,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          variant.status,
                          style: AppFonts.captionSemiBold.copyWith(
                            color: variant.isAvailable
                                ? (variant.status.contains('left') ? AppColors.accentOrange : AppColors.freshGreen)
                                : AppColors.errorAlert,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
