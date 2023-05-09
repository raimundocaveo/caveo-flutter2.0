import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class SearchTextInput extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;

  const SearchTextInput({super.key, required this.onChanged, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        onChanged: onChanged,
        style: AppFonts.golosTextRegular(14, AppColors.grey),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: const BorderSide(color: AppColors.lightGrey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: const BorderSide(color: AppColors.blueHight),
          ),
          contentPadding: const EdgeInsets.all(16),
          hintText: hintText,
          prefixIcon: const Icon(Icons.search),
        ),
      ),
    );
  }
}
