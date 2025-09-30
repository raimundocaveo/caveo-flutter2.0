import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class InvoiceDetailBusinessPayer extends StatelessWidget {
  final String businessName;
  const InvoiceDetailBusinessPayer({
    super.key,
    required this.businessName,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      businessName,
      style: Tokens.typography.paragraph01Regular.copyWith(
        color: Tokens.colors.lightBackground.s50,
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }
}
