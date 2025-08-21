import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../view_model/create_personal_payer_viewmodel.dart';
import 'personap_payer_resume_item.dart';

class PersonalPayerResumeScreen extends StatefulWidget {
  const PersonalPayerResumeScreen({super.key});

  @override
  State<PersonalPayerResumeScreen> createState() =>
      _PersonalPayerResumeScreenState();
}

class _PersonalPayerResumeScreenState extends State<PersonalPayerResumeScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreatePersonalPayerViewModel>();
    return DefaultNewScaffold(
      autoResize: false,
      title: 'Cadastro de cliente',
      body: Padding(
        padding: EdgeInsets.all(Tokens.spacing.s20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirme os dados do cliente cadastrado',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s16),
            PersonalPayerResumeItem(
              icon: Icons.person,
              title: vm.formEntity.name,
              subtitle: vm.formEntity.taxId.formattedValue,
            ),
            SizedBox(height: Tokens.spacing.s8),
            Divider(
              color: Tokens.colors.lightBackground.s500,
              thickness: 1,
            ),
            SizedBox(height: Tokens.spacing.s8),
            PersonalPayerResumeItem(
              icon: Icons.map_outlined,
              title: 'Endereço',
              subtitle: vm.formEntity.formattedAddress(),
            )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(Tokens.spacing.s20),
        child: ButtonWidget(
          onPressed: () {},
          text: 'Confirmar',
        ),
      ),
    );
  }
}
