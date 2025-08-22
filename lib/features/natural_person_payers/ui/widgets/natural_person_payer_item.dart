import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

class NaturalPersonPayerItemWidget extends StatelessWidget {
  final String? documentNumber;
  final String enterpriseName;
  final VoidCallback onTap;

  const NaturalPersonPayerItemWidget({
    super.key,
    required this.documentNumber,
    required this.enterpriseName,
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
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s12),
            child: Row(
              children: [
                const InvoiceContainerIcon(),
                SizedBox(width: Tokens.spacing.s12),
                InvoiceContainerContent(
                  documentNumber: documentNumber ?? 'Não faturada',
                  enterpriseName: enterpriseName,
                ),
                Icon(
                  Icons.chevron_right,
                  color: Tokens.colors.neutral.s500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InvoiceContainerContent extends StatelessWidget {
  final String documentNumber;
  final String enterpriseName;
  const InvoiceContainerContent({
    super.key,
    required this.documentNumber,
    required this.enterpriseName,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            documentNumber,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutralDark.s800,
            ),
          ),
          Text(
            enterpriseName,
            style: Tokens.typography.paragraph02Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ],
      ),
    );
  }
}

class InvoiceContainerIcon extends StatelessWidget {
  const InvoiceContainerIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brandGreen.s50,
        borderRadius: BorderRadius.circular(Tokens.spacing.s4),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: Icon(
        Icons.local_hospital_rounded,
        color: Tokens.colors.neutralDark.s500,
      ),
    );
  }
}
