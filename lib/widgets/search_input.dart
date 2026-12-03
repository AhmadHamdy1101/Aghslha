import 'package:flutter/material.dart';
import '../core/utils/colors.dart';
import '../core/utils/fonts.dart';

class SearchInput extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  const SearchInput({
    Key? key,
    this.controller,
    this.onChanged,
    this.hintText = 'Fifth Settlement',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppFonts.bodyMedium,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppFonts.bodyMedium.copyWith(color: AppColors.disabledText),
          prefixIcon: const Icon(Icons.search, color: AppColors.darkText, size: 20),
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
    );
  }
}
