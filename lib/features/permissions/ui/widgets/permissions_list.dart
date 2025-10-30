import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../viewmodel/permissions_viewmodel.dart';
import 'permission_item.dart';

class PermissionsList extends StatelessWidget {
  const PermissionsList({
    super.key,
    required this.onActivityTap,
  });

  final VoidCallback onActivityTap;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PermissionsViewModel>();

    return Column(
      children: [
        Text(
          'Ative as permissões abaixo para continuar usando o app Caveo.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        SizedBox(height: Tokens.spacing.s16),
        if (Platform.isIOS) ...[
          PermissionItem(
            title: 'Acompanhamento de atividade',
            description:
                'Acompanhamento de sua atividade no app para melhorarmos a experiência como um todo. ',
            value: viewModel.activityPermissionStatus.statusGranted,
            onTap: onActivityTap,
            onChanged: (value) => onActivityTap(),
          ),
        ],
        SizedBox(height: Tokens.spacing.s80),
      ],
    );
  }
}
