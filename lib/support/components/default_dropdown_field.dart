import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class DefaultDropdownField extends StatelessWidget {
  final String label;
  final String? errorText;
  final List<String> items;
  final String initialValue;
  final void Function(String?) onChanged;

  const DefaultDropdownField({
    super.key,
    this.errorText,
    required this.items,
    required this.label,
    required this.onChanged,
    required this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        highlightColor: AppColors.transparent,
        splashColor: AppColors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          Text(
            label,
            style: AppFonts.golosTextMedium(14, AppColors.greyHight.withAlpha(230)),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: initialValue,
            style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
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
            ),
            onChanged: onChanged,
            items: items.map<DropdownMenuItem<String>>((value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
          Visibility(
            visible: errorText?.isNotEmpty ?? false,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                errorText ?? '',
                style: AppFonts.golosTextMedium(14, AppColors.red),
              ),
            ),
          )
        ],
      ),
    );
  }
}
