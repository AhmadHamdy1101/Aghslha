import 'package:flutter/material.dart';
import '../core/utils/colors.dart';
import '../core/utils/fonts.dart';

class PhoneInput extends StatelessWidget {
  final TextEditingController? controller;
  final String countryCode;
  final ValueChanged<String>? onChanged;

  const PhoneInput({
    Key? key,
    this.controller,
    this.countryCode = '+20',
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Row(
        children: [
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.grayBorder, width: 1),
            ),
            alignment: Alignment.center,
            child: Text(
              countryCode,
              style: AppFonts.bodyMedium.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 48,
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                keyboardType: TextInputType.phone,
                style: AppFonts.bodyMedium,
                decoration: InputDecoration(
                  hintText: '100 555 0192',
                  hintStyle: AppFonts.bodyMedium.copyWith(color: AppColors.disabledText),
                  filled: true,
                  fillColor: AppColors.surfaceWhite,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
            ),
          ),
        ],
      ),
    );
  }
}
