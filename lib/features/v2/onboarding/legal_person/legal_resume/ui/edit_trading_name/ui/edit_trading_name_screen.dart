import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../view_models/legal_resume_viewmodel.dart';
import '../../legal_resume_edit_scaffold_widget.dart';

class EditTradingNameScreen extends StatefulWidget {
  const EditTradingNameScreen({super.key});

  @override
  State<EditTradingNameScreen> createState() => _EditTradingNameScreenState();
}

class _EditTradingNameScreenState extends State<EditTradingNameScreen> {
  final TextEditingController _tradingNameController = TextEditingController();

  late LegalResumeViewModel _viewModel;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    _viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);

    _tradingNameController.value = TextEditingValue(
      text: _viewModel.legalPerson.enterpriseTradingName,
      selection: TextSelection.collapsed(
        offset: _viewModel.legalPerson.enterpriseTradingName.length,
      ),
    );
  }

  @override
  void dispose() {
    _tradingNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return LegalResumeEditScaffoldWidget(
      title: 'Nome Fantasia da empresa',
      description: 'Escolha um nome que você se identifique, é assim\n'
          'que sua empresa será conhecida no mercado e pelo\n'
          'público.',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            ListenableBuilder(
              listenable: _tradingNameController,
              builder: (context, child) {
                return UnderlineTextInput(
                  controller: _tradingNameController,
                  helperText: 'Nome Fantasia é o nome comercial da sua empresa',
                  rightIcon: _renderRightIcon(),
                  onTapIcon: _clearTradingName,
                );
              },
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Tokens.colors.neutral.s50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A Razão Social será:',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.brand.s800,
                    ),
                  ),
                  Text(
                    _viewModel.legalPerson.enterpriseLegalName,
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutral.s900,
                    ),
                  ),
                  Text(
                    'Razão Social é o nome legal da sua empresa e não pode\n'
                    'ser alterada, conforme regras das Juntas Comerciais,\n'
                    'órgãos responsáveis pelo registro de empresas.',
                    style: Tokens.typography.paragraph02Regular.copyWith(
                      color: Tokens.colors.neutral.s500,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      footer: ListenableBuilder(
        listenable: Listenable.merge([
          _tradingNameController,
        ]),
        builder: (context, child) {
          return ButtonWidget(
            text: 'Confirmar',
            onPressed: () {
              final isValid = _formKey.currentState?.validate() ?? false;

              if (isValid) {
                _viewModel.updateEnterpriseTradingName(
                  _tradingNameController.text,
                );

                Navigator.pop(context);
              }
            },
            isDisabled: _tradingNameController.text.isEmpty,
          );
        },
      ),
    );
  }

  Icon? _renderRightIcon() {
    if (_tradingNameController.text.isEmpty) {
      return null;
    }

    return const Icon(Icons.close);
  }

  void _clearTradingName() {
    if (_tradingNameController.text.isEmpty) {
      return;
    }

    _tradingNameController.clear();
  }
}
