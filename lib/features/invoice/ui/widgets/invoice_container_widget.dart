import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class InvoiceContainerWidget extends StatelessWidget {
  const InvoiceContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(Tokens.spacing.s12),
            border: Border.all(color: Tokens.colors.neutral.s200),
          ),
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s12),
            child: Row(
              children: [
                const InvoiceContainerIcon(),
                SizedBox(width: Tokens.spacing.s12),
                const InvoiceContainerContent(),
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
  const InvoiceContainerContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '11 de abril de 2025',
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
          Text(
            'Caveo Tecnologia',
            style: Tokens.typography.paragraph02Medium.copyWith(
              color: Tokens.colors.digitalBlue.s800,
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
        Icons.receipt_long,
        color: Tokens.colors.brandGreen.s500,
      ),
    );
  }
}
