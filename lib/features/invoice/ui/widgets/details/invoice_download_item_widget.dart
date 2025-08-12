import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class InvoiceDownloadItemWidget extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;

  const InvoiceDownloadItemWidget({
    super.key,
    required this.label,
    this.icon = Icons.download_outlined,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Baixar nota em PDF',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.darkBackground.s500,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    icon,
                    color: Tokens.colors.darkBackground.s500,
                    size: Tokens.spacing.s20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
