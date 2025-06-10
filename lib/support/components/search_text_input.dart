import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';

class SearchTextInput extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;

  const SearchTextInput({
    super.key,
    required this.onChanged,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: Tokens.typography.paragraph01Regular.copyWith(
        color: Tokens.colors.neutral.s900,
      ),
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Tokens.borderRadius.r8),
          borderSide: BorderSide(color: Tokens.colors.neutralLight.s800),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Tokens.borderRadius.r8),
          borderSide: BorderSide(color: Tokens.colors.brand.s700, width: 2),
        ),
        contentPadding: EdgeInsets.all(Tokens.spacing.s20),
        hintText: hintText,
        prefixIcon: Icon(
          Icons.search,
          color: Tokens.colors.neutralLight.s800,
        ),
      ),
    );
  }
}
