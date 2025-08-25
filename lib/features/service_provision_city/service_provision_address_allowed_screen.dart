import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../../design-system/ui/text_input/outline_text_input.dart';
import '../../support/components/default_new_scaffold.dart';

class ServiceProvisionAddressAllowedScreen extends StatefulWidget {
  const ServiceProvisionAddressAllowedScreen({super.key});

  @override
  State<ServiceProvisionAddressAllowedScreen> createState() =>
      _ServiceProvisionAddressAllowedScreenState();
}

class _ServiceProvisionAddressAllowedScreenState
    extends State<ServiceProvisionAddressAllowedScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: '',
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informe a cidade que prestou serviço',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s20),
            OutlineTextInput(
              leftIcon: Icon(
                Icons.search_outlined,
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
          ],
        ),
      ),
    );
  }
}
