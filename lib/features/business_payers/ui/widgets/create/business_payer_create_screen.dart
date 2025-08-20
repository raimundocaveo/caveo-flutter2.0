import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/icon_button.dart';
import '../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../support/components/scrollable_scaffold.dart';

class BusinessPayerCreateScreen extends StatefulWidget {
  const BusinessPayerCreateScreen({super.key});

  @override
  State<BusinessPayerCreateScreen> createState() =>
      _BusinessPayerCreateScreenState();
}

class _BusinessPayerCreateScreenState extends State<BusinessPayerCreateScreen> {
  @override
  Widget build(BuildContext context) {
    return ScrollableScaffold(
      title: 'Cadastro cliente PJ',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informe o CNPJ',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          SizedBox(height: Tokens.spacing.s16),
          UnderlineTextInput(
            hintText: '000.000.000/0001-01',
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              MaskTextInputFormatter(
                mask: '##.###.###/####-##',
                filter: {'#': RegExp(r'[0-9]')},
              ),
            ],
          ),
          SizedBox(height: Tokens.spacing.s4),
          Text(
            'Informe o CNPJ que deve ser cadastrado.',
            style: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
        ],
      ),
      floatingActionButton: Align(
        alignment: Alignment.bottomRight,
        child: IconButtonWidget(
          isLoading: false,
          onPressed: () {},
          icon: const Icon(Icons.arrow_forward_ios_outlined),
        ),
      ),
    );
  }
}
