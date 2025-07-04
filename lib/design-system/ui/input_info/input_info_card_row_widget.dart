import 'package:flutter/material.dart';

import '../../tokens.dart';

class InputInfoCardRowWidget extends StatelessWidget {
  final String label;
  final String? value;
  final String? subText;
  final String? tag;
  final VoidCallback onTap;

  const InputInfoCardRowWidget({
    super.key,
    required this.label,
    required this.value,
    this.subText,
    this.tag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Tokens.colors.brand.s100,
      highlightColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Tokens.spacing.s16,
          horizontal: Tokens.spacing.s16,
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildTextColumn(
                label: label,
                value: value,
                subText: subText,
                tag: tag,
                onTap: onTap,
              ),
            ),
            SizedBox(width: Tokens.spacing.s16),
            GestureDetector(
              onTap: onTap,
              child: Text(
                'Alterar',
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.brandGreen.s600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextColumn({
    required String label,
    required String? value,
    String? subText,
    String? tag,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        Text(
          value ?? 'Não informado',
          style: Tokens.typography.paragraph01Medium.copyWith(
            color: value != null
                ? Tokens.colors.neutralDark.s500
                : Tokens.colors.neutralDark.s100,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        if (tag != null)
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: EdgeInsets.symmetric(
              horizontal: Tokens.spacing.s8,
              vertical: Tokens.spacing.s4,
            ),
            decoration: BoxDecoration(
              color: Tokens.colors.brandGreen.s700,
              borderRadius: const BorderRadius.all(
                Radius.circular(99999),
              ),
            ),
            child: Text(
              tag!,
              style: Tokens.typography.paragraph02Medium.copyWith(
                color: Tokens.colors.neutral.s50,
              ),
            ),
          ),
        if (subText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              subText,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
          ),
      ],
    );
  }
}
