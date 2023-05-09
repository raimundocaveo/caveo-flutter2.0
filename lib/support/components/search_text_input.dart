import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';

class SearchTextInput extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;

  const SearchTextInput({super.key, required this.onChanged, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          decoration: BoxDecoration(
            color: ApplicationColors.white,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: AppColors.grey.withOpacity(0.2),
            ),
          ),
          child: TextField(
            onChanged: onChanged,
            textInputAction: TextInputAction.search,
            style: AppFonts.golosTextRegular(14, AppColors.lightGrey03),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
              hintText: hintText,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
        ),
      ),
    );
  }
}
