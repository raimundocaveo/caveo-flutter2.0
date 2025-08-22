import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import '../../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../view_model/create_natural_person_payer_viewmodel.dart';

class NaturalPersonPayerDataScreen extends StatefulWidget {
  const NaturalPersonPayerDataScreen({super.key});

  @override
  State<NaturalPersonPayerDataScreen> createState() =>
      _NaturalPersonPayerDataScreenState();
}

class _NaturalPersonPayerDataScreenState
    extends State<NaturalPersonPayerDataScreen> {
  final TextEditingController _taxIdController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  final FocusNode _taxIdFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _taxIdFocusNode.addListener(() {
        if (!_taxIdFocusNode.hasFocus) {
          setState(() {
            _formKey.currentState?.validate();
          });
        }
      });

      setState(() {
        _formKey.currentState?.validate();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ScrollableScaffold(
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
              controller: _taxIdController,
              focusNode: _taxIdFocusNode,
              validator: (value) {
                try {
                  NaturalPersonTaxIdValueObject.create(value ?? '');
                  return null;
                } on ArgumentError catch (e) {
                  return e.message;
                } on Object {
                  return 'CPF inválido';
                }
              },
              keyboardType: TextInputType.number,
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
              controller: _nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nome completo é obrigatório';
                }

                return null;
              },
            )
          ],
        ),
        floatingActionButton: ButtonWidget(
          onPressed: () {
            final isValid = _formKey.currentState?.validate() ?? false;
            if (!isValid) {
              return;
            }
            final viewModel = context.read<CreateNaturalPersonPayerViewModel>();

            viewModel.updatePersonalData(
              name: _nameController.text,
              taxId: _taxIdController.text,
            );

            Navigator.of(context).pushNamed(AppRoutes.personalPayerAddress);
          },
          text: 'Continuar',
        ),
      ),
    );
  }
}
