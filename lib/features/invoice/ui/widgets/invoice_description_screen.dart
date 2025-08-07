import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/utils/app_routes.dart';
import '../../domain/value-object/invoice_description.dart';
import '../viewmodel/invoice_viewmodel.dart';

class InvoiceDescriptionScreen extends StatefulWidget {
  const InvoiceDescriptionScreen({super.key});

  @override
  State<InvoiceDescriptionScreen> createState() =>
      _InvoiceDescriptionScreenState();
}

class _InvoiceDescriptionScreenState extends State<InvoiceDescriptionScreen> {
  final TextEditingController _valueController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _wasEdited = false;

  late final bool isEditing = (ModalRoute.of(context)?.settings.arguments
          as Map<String, dynamic>?)?['isEditing'] ??
      false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _valueController.value = TextEditingValue(
        text: context.read<InvoiceViewModel>().invoice.description.description,
      );

      setState(() {
        _formKey.currentState?.validate();
      });
    });
  }

  @override
  void dispose() {
    _valueController.dispose();
    _formKey.currentState?.dispose();
    _wasEdited = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceViewModel>();
    return Form(
      key: _formKey,
      child: DefaultNewScaffold(
        title: 'Emitir nota fiscal',
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Adicione uma descrição a nota fiscal',
                  style: Tokens.typography.heading02Medium.copyWith(
                    color: Tokens.colors.neutralDark.s700,
                  ),
                ),
                SizedBox(height: Tokens.spacing.s24),
                Text(
                  'Insira aqui a descrição da nota',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
                SizedBox(height: Tokens.spacing.s8),
                OutlineTextInput(
                  minLines: 4,
                  maxLength: 255,
                  maxLines: 8,
                  controller: _valueController,
                  onChanged: (value) {
                    if (!_wasEdited) {
                      setState(() => _wasEdited = true);
                    }
                    invoiceViewModel.updateDescription(value);
                    setState(() {});
                  },
                  validator: (value) {
                    if (!_wasEdited) return null;
                    try {
                      InvoiceDescriptionValueObject.create(
                        value ?? '',
                      );
                      return null;
                    } on ArgumentError catch (e) {
                      return e.message;
                    } on Object {
                      return 'Valor inválido';
                    }
                  },
                  keyboardType: TextInputType.multiline,
                  hintText:
                      'Serviços médicos prestados durante o período de  xx/2025. Pagamento para o PIX: 000.000.000/0001-01.',
                )
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            bottom: Tokens.spacing.s32,
            left: Tokens.spacing.s20,
            right: Tokens.spacing.s20,
            top: Tokens.spacing.s32,
          ),
          child: ButtonWidget(
            isDisabled:
                !_wasEdited || _formKey.currentState?.validate() == false,
            onPressed: () {
              if (isEditing) {
                Navigator.of(context).popUntil(
                  ModalRoute.withName(AppRoutes.invoiceReview),
                );

                return;
              }

              Navigator.of(context).pushNamed(AppRoutes.invoiceReview);
            },
            text: 'Continuar',
          ),
        ),
      ),
    );
  }
}
