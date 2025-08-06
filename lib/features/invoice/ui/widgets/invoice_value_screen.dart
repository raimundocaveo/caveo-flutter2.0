import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../support/components/default_new_scaffold.dart';

class InvoiceValueScreen extends StatefulWidget {
  const InvoiceValueScreen({super.key});

  @override
  State<InvoiceValueScreen> createState() => _InvoiceValueScreenState();
}

class _InvoiceValueScreenState extends State<InvoiceValueScreen> {
  final TextEditingController _valueController = TextEditingController();

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
        title: 'Emitir nota fiscal',
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Informe o valor da nota fiscal',
                  style: Tokens.typography.heading02Medium
                      .copyWith(color: Tokens.colors.neutralDark.s700),
                ),
                SizedBox(height: Tokens.spacing.s24),
                UnderlineTextInput(
                  controller: _valueController,
                  hintText: 'R\$ 0,00',
                  rightIcon: const Icon(Icons.close),
                  onTapIcon: () {
                    _valueController.clear();
                  },
                ),
                SizedBox(height: Tokens.spacing.s4),
                Text(
                  'Valor da nota fiscal',
                  style: Tokens.typography.paragraph02Regular.copyWith(
                    color: Tokens.colors.neutral.s600,
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
