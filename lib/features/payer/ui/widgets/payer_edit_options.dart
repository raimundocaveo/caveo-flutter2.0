import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/utils/invoice_app_routes.dart';
import 'payer_edit_options_item.dart';

class PayerEditOptions extends StatelessWidget {
  final String payerId;
  const PayerEditOptions({
    super.key,
    required this.payerId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PayerEditOptionsItem(
          title: 'Editar cliente',
          onTap: () {
            Navigator.pushNamed(
              context,
              AccountingAppRoutes.updateBusinessPayer,
              arguments: payerId,
            );
          },
          icon: Icons.more_vert,
        ),
        SizedBox(height: Tokens.spacing.s8),
        PayerEditOptionsItem(
          title: 'Excluir cliente',
          onTap: () {},
          icon: Icons.delete_outline,
        ),
      ],
    );
  }
}
