import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../support/components/scrollable_scaffold.dart';

class PersonalPayerDataScreen extends StatefulWidget {
  const PersonalPayerDataScreen({super.key});

  @override
  State<PersonalPayerDataScreen> createState() =>
      _PersonalPayerDataScreenState();
}

class _PersonalPayerDataScreenState extends State<PersonalPayerDataScreen> {
  @override
  Widget build(BuildContext context) {
    return ScrollableScaffold(
      title: 'Cadastro de cliente',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informe os dados do cliente',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          SizedBox(
            height: Tokens.spacing.s16,
          ),
          OutlineTextInput(
            label: 'CPF',
            hintText: '000.000.000-00',
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              MaskTextInputFormatter(
                mask: '###.###.###-##',
                filter: {'#': RegExp(r'[0-9]')},
              )
            ],
          ),
          SizedBox(
            height: Tokens.spacing.s16,
          ),
          OutlineTextInput(
            label: 'Nome completo',
            hintText: 'Digite o nome completo',
          )
        ],
      ),
      floatingActionButton: ButtonWidget(
        onPressed: () {},
        text: 'Continuar',
      ),
    );
  }
}
