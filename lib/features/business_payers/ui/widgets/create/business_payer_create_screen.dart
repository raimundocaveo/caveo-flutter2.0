import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/icon_button.dart';
import '../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../view_model/create_payer_viewmodel.dart';

class BusinessPayerCreateScreen extends StatefulWidget {
  const BusinessPayerCreateScreen({super.key});

  @override
  State<BusinessPayerCreateScreen> createState() =>
      _BusinessPayerCreateScreenState();
}

class _BusinessPayerCreateScreenState extends State<BusinessPayerCreateScreen> {
  final TextEditingController _cnpjController = TextEditingController();
  String cnpj = '';
  late CreatePayerViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<CreatePayerViewModel>(
      context,
      listen: false,
    );

    _viewModel.consultEnterpriseCommand.addListener(_listenable);
  }

  void _listenable() {
    if (_viewModel.consultEnterpriseCommand.isSuccess) {
      Navigator.of(context).pushNamed(AppRoutes.businessPayerResume);
    }
  }

  @override
  void dispose() {
    _cnpjController.dispose();
    _viewModel.consultEnterpriseCommand.removeListener(_listenable);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CreatePayerViewModel>();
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
          AnimatedBuilder(
              animation: viewModel.consultEnterpriseCommand,
              builder: (context, snapshot) {
                return UnderlineTextInput(
                  hintText: '000.000.000/0001-01',
                  error: viewModel.consultEnterpriseCommand.isFailure,
                  errorText: viewModel.consultEnterpriseCommand.isFailure
                      ? 'Não foi possível consultar o CNPJ'
                      : null,
                  keyboardType: TextInputType.number,
                  controller: _cnpjController,
                  onChanged: (value) {
                    cnpj = value;
                  },
                  inputFormatters: [
                    MaskTextInputFormatter(
                      mask: '##.###.###/####-##',
                      filter: {'#': RegExp(r'[0-9]')},
                    )
                  ],
                );
              }),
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
        child: AnimatedBuilder(
            animation: viewModel.consultEnterpriseCommand,
            builder: (context, snapshot) {
              return IconButtonWidget(
                isLoading: viewModel.consultEnterpriseCommand.isRunning,
                onPressed: () {
                  viewModel.consultEnterpriseCommand.reset();
                  viewModel.consultEnterpriseCommand.execute(
                    cnpj.replaceAll(RegExp(r'\D'), ''),
                  );
                },
                icon: const Icon(Icons.arrow_forward_ios_outlined),
              );
            }),
      ),
    );
  }
}
