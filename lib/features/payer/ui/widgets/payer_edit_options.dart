import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/utils/accounting_app_routes.dart';
import 'payer_edit_options_item.dart';

class PayerEditOptions extends StatelessWidget {
  final String payerId;
  final VoidCallback onEditTap;
  const PayerEditOptions({
    super.key,
    required this.payerId,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PayerEditOptionsItem(
          title: 'Editar cliente',
          onTap: onEditTap,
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
