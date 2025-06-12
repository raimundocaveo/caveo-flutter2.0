import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../../design-system/ui/button.dart';
import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../utils/localize.dart';

class DefaultDialog extends StatelessWidget {
  const DefaultDialog({
    super.key,
    required this.title,
    this.description = '',
    this.textConfirm,
    this.onConfirm,
  });

  final String title;
  final String description;
  final String? textConfirm;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return AlertDialog(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16))),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: Tokens.typography.heading01Medium
                    .copyWith(color: AppColors.darkGrey04)),
            if (description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(description,
                    textAlign: TextAlign.center,
                    style: Tokens.typography.paragraph01Regular
                        .copyWith(color: AppColors.grey)),
              ),
          ],
        ),
      ),
      actions: [
        ButtonWidget(text: textConfirm ?? l10n.closeLabel, onPressed: onConfirm)
      ],
    );
  }
}
