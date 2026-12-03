import 'package:flutter/material.dart';
import '../core/utils/colors.dart';
import '../core/utils/fonts.dart';

enum ButtonVariant { primaryCTA, confirmMint, secondary, destructive, disabled }

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final double? width;
  final double height;

  const PrimaryButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primaryCTA,
    this.width,
    this.height = 48,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    BorderSide? borderSide;

    switch (variant) {
      case ButtonVariant.primaryCTA:
        backgroundColor = AppColors.primaryBlue;
        textColor = AppColors.surfaceWhite;
        break;
      case ButtonVariant.confirmMint:
        backgroundColor = AppColors.freshGreen;
        textColor = AppColors.surfaceWhite;
        break;
      case ButtonVariant.secondary:
        backgroundColor = AppColors.surfaceWhite;
        textColor = AppColors.primaryBlue;
        borderSide = const BorderSide(color: AppColors.grayBorder, width: 1);
        break;
      case ButtonVariant.destructive:
        backgroundColor = const Color(0xFFFEE2E2);
        textColor = AppColors.errorAlert;
        break;
      case ButtonVariant.disabled:
        backgroundColor = AppColors.disabledBg;
        textColor = AppColors.disabledText;
        break;
    }

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: variant == ButtonVariant.disabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: borderSide ?? BorderSide.none,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Text(
          text,
          style: AppFonts.titleLarge.copyWith(
            color: textColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
