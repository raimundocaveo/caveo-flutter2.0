import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../config/router/routes/invoice_routes.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/icon_button.dart';
import '../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../invoice/domain/entities/payer.dart';
import '../../../../invoice/ui/viewmodel/invoice_form_viewmodel.dart';
import '../../../../invoice/ui/viewmodel/invoice_viewmodel.dart';
import '../../../../payer/ui/data/models/payer_api_model.dart';
import '../../../domain/business_payer_entity.dart';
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

  late InvoiceFormViewModel invoiceFormViewModel;
  late final InvoiceViewModel invoiceViewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<CreatePayerViewModel>(
      context,
      listen: false,
    );

    invoiceFormViewModel = Provider.of<InvoiceFormViewModel>(
      context,
      listen: false,
    );

    invoiceViewModel = Provider.of<InvoiceViewModel>(
      context,
      listen: false,
    );

    _viewModel.consultEnterpriseCommand
        .addListener(_listenableConsultEnterprise);
    _viewModel.canCreatePayerCommand.addListener(_listenableCanCreatePayer);
    _viewModel.getPayerByDocumentNumberCommand
        .addListener(_handleContinueWithExistingPayer);
  }

  void handleCanCreatePayer() {
    _viewModel.canCreatePayerCommand
        .execute(cnpj.replaceAll(RegExp(r'\D'), ''));
  }

  void _listenableConsultEnterprise() {
    if (_viewModel.consultEnterpriseCommand.value.isSuccess) {
      handleCanCreatePayer();
    }
  }

  void _listenableCanCreatePayer() {
    if (_viewModel.canCreatePayerCommand.value.isSuccess) {
      const BusinessPayerResumeRoute().push(context);
    }

    if (_viewModel.canCreatePayerCommand.value.isFailure) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        elevation: 0,
        builder: (context) {
          return TrayWidget(
            children: [
              Text(
                'Esse cliente já está cadastrado!',
                style: Tokens.typography.heading01Bold.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'O CNPJ que você cadastrou já está salvo na nossa base. Você quer continuar usando ele para emitir a nota fiscal ou prefere usar outro?',
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              AnimatedBuilder(
                animation: _viewModel.getPayerByDocumentNumberCommand,
                builder: (context, snapshot) {
                  return ButtonWidget(
                    isDisabled: _viewModel
                        .getPayerByDocumentNumberCommand.value.isRunning,
                    isLoading: _viewModel
                        .getPayerByDocumentNumberCommand.value.isRunning,
                    onPressed: () {
                      _viewModel.getPayerByDocumentNumberCommand.execute(
                        cnpj.replaceAll(RegExp(r'\D'), ''),
                      );
                    },
                    text: 'Emitir para esse CNPJ',
                  );
                },
              ),
              SizedBox(height: Tokens.spacing.s12),
              ButtonWidget(
                variant: ButtonVariant.secondary,
                onPressed: () {
                  context.pop();

                  _viewModel.canCreatePayerCommand.reset();
                },
                text: 'Fechar',
              ),
            ],
          );
        },
      );
    }
  }

  void _handleContinueWithExistingPayer() {
    if (!_viewModel.getPayerByDocumentNumberCommand.value.isSuccess) {
      return;
    }

    final payer = _viewModel.getPayerByDocumentNumberCommand.value
        as SuccessCommand<PayerAPIModel>;

    invoiceFormViewModel.updatePayer(
      PayerEntity.createBusinessPayer(
        businessPayer: BusinessPayerEntity.create(
          id: payer.value.id.toString(),
          name: payer.value.name,
          documentNumber: payer.value.documentNumber,
          email: payer.value.email,
        ),
      ),
    );

    if (invoiceViewModel.canChangeServiceCity) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.serviceProvisionCity,
        ModalRoute.withName(AppRoutes.payer),
      );

      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.invoiceValue,
      ModalRoute.withName(AppRoutes.payer),
    );
  }

  @override
  void dispose() {
    _cnpjController.dispose();
    _viewModel.consultEnterpriseCommand
        .removeListener(_listenableConsultEnterprise);
    _viewModel.canCreatePayerCommand.removeListener(_listenableCanCreatePayer);
    _viewModel.getPayerByDocumentNumberCommand
        .removeListener(_handleContinueWithExistingPayer);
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
                  hintText: '00.000.000/0001-01',
                  error: viewModel.consultEnterpriseCommand.value.isFailure,
                  errorText: viewModel.consultEnterpriseCommand.value.isFailure
                      ? 'CNPJ inválido'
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
          animation: Listenable.merge([
            viewModel.consultEnterpriseCommand,
            viewModel.canCreatePayerCommand
          ]),
          builder: (context, snapshot) {
            return IconButtonWidget(
              isLoading: viewModel.consultEnterpriseCommand.value.isRunning ||
                  viewModel.canCreatePayerCommand.value.isRunning,
              onPressed: () {
                viewModel.consultEnterpriseCommand.reset();
                viewModel.consultEnterpriseCommand.execute(
                  cnpj.replaceAll(RegExp(r'\D'), ''),
                );
              },
              icon: const Icon(
                Icons.arrow_forward_outlined,
              ),
            );
          },
        ),
      ),
    );
  }
}
