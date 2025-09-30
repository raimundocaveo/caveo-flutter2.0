import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/modal.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../design-system/ui/switch/custom_switch.dart';
import '../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../shared/utils/currency _input_formatter.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../automatic_transfer/viewmodel/automatic_transfer_viewmodel.dart';
import '../../../loading_state/ui/widgets/loading_screen.dart';
import '../../use_cases/tax_simulator_without_billing_use_case.dart';

abstract class TransferRequestAmountViewModelProtocol with ChangeNotifier {
  String get inputValue;
  bool get isButtonDisabled;
  bool get isSubmitting;
  TextEditingController get textController;
  bool get isLoading;
  String get balance;
  TaxSimulateResponse? get taxSimulationResult;
  String get availableBalanceAfterTaxes;
  AsyncResult<Unit> handleUpdateConfig(bool isEnabled);

  void updateInputValue(String value);
  void onPressContinue();
  Future<void> loadContent();

  bool get isNationalSimpleOptant;
}

class TransferRequestAmountView extends StatefulWidget {
  final TransferRequestAmountViewModelProtocol viewModel;

  final Command1<Object, bool> handleUpdateConfig;

  const TransferRequestAmountView({
    super.key,
    required this.viewModel,
    required this.handleUpdateConfig,
  });

  @override
  State<TransferRequestAmountView> createState() =>
      _TransferRequestAmountViewState();
}

class _TransferRequestAmountViewState extends State<TransferRequestAmountView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: widget.viewModel,
      child: DefaultNewScaffold(
        title: 'Transferências',
        body: RefreshIndicator(
          onRefresh: widget.viewModel.loadContent,
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: widget.viewModel,
                builder: (_, __) {
                  if (widget.viewModel.isLoading)
                    return const LoadingPlaceholder();

                  return Consumer<TransferRequestAmountViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              SizedBox(height: Tokens.spacing.s24),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Tokens.spacing.s24),
                                child: Text(
                                  'Qual é o valor da transferência?',
                                  style: Tokens.typography.heading01Medium
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                                ),
                              ),
                              SizedBox(height: Tokens.spacing.s4),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Tokens.spacing.s24),
                                child: Text(
                                  'Saldo disponível: ${viewModel.balance}',
                                  style: Tokens.typography.heading02Regular
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Tokens.spacing.s24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextFormField(
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        CurrencyInputFormatter(),
                                      ],
                                      controller: viewModel.textController,
                                      onChanged: viewModel.updateInputValue,
                                      style: Tokens.typography.heading02Regular
                                          .copyWith(
                                        color: Tokens.colors.neutralDark.s300,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: viewModel.inputValue,
                                        hintStyle: Tokens
                                            .typography.heading02Regular
                                            .copyWith(
                                          color: Tokens.colors.neutralDark.s300,
                                        ),
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Tokens
                                                  .colors.neutralDark.s300),
                                        ),
                                        focusedBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Tokens.colors.brand.s500),
                                        ),
                                      ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                    ),
                                    SizedBox(height: Tokens.spacing.s4),
                                    Visibility(
                                      visible: viewModel.isNationalSimpleOptant,
                                      child: Text(
                                        'Sugerimos que transfira até ${viewModel.availableBalanceAfterTaxes}',
                                        style: Tokens
                                            .typography.paragraph02Regular
                                            .copyWith(
                                          color: Tokens.colors.neutralDark.s300,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: Tokens.spacing.s24,
                                    ),
                                    SizedBox(
                                      height: Tokens.spacing.s16,
                                    ),
                                    Visibility(
                                      visible: viewModel.isNationalSimpleOptant,
                                      child: const MaxTransferAlert(),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: Tokens.spacing.s24),
                            ],
                          ),
                          AnimatedBuilder(
                            animation: viewModel,
                            builder: (_, __) {
                              return Positioned(
                                bottom: Tokens.spacing.s36,
                                right: Tokens.spacing.s24,
                                child: FloatingActionButton(
                                  disabledElevation: 0,
                                  elevation: 0,
                                  onPressed: viewModel.isButtonDisabled ||
                                          viewModel.isSubmitting ||
                                          viewModel.isLoading
                                      ? null
                                      : viewModel.onPressContinue,
                                  backgroundColor: viewModel.isButtonDisabled ||
                                          viewModel.isSubmitting ||
                                          viewModel.isLoading
                                      ? Tokens.colors.darkBackground.s200
                                      : Tokens.colors.brand.s700,
                                  child: viewModel.isSubmitting
                                      ? SizedBox(
                                          width: Tokens.spacing.s24,
                                          height: Tokens.spacing.s24,
                                          child: CircularProgressIndicator(
                                            valueColor: AlwaysStoppedAnimation<
                                                    Color>(
                                                Tokens.colors.neutralLight.s50),
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Icon(Icons.arrow_forward,
                                          color:
                                              Tokens.colors.neutralLight.s50),
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class MaxTransferAlert extends StatelessWidget {
  const MaxTransferAlert({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TransferRequestAmountViewModelProtocol>();
    final tax = viewModel.taxSimulationResult;

    if (tax == null) {
      return const SizedBox.shrink();
    }

    return Alert(
      type: AlertType.success,
      body: MaxTransferBody(tax: tax),
    );
  }
}

class MaxTransferBody extends StatefulWidget {
  final TaxSimulateResponse tax;
  const MaxTransferBody({super.key, required this.tax});
  final bool parametro = false;

  @override
  State<MaxTransferBody> createState() => _MaxTransferBodyState();
}

class _MaxTransferBodyState extends State<MaxTransferBody> {
  late final AutomaticTransferViewModel viewModel;
  late final Command0<bool> getAutomaticTransferConfig;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<AutomaticTransferViewModel>();
    getAutomaticTransferConfig = Command0(() async {
      return await viewModel.loadAutomaticTransferConfig();
    });

    getAutomaticTransferConfig.execute();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TransferRequestAmountViewModelProtocol>();
    final totalTaxes = widget.tax.totalTaxes.toMoney();
    final automaticTransferViewModel =
        context.watch<AutomaticTransferViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reserve para tributos',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(width: Tokens.spacing.s8),
            Expanded(
              child: Text(
                totalTaxes,
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.neutral.s800,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                maxLines: 1,
                textAlign: TextAlign.end,
              ),
            ),
            SizedBox(width: Tokens.spacing.s4),
            InkWell(
              borderRadius: BorderRadius.circular(Tokens.borderRadius.r20),
              onTap: () {
                showModal(context: context, body: const ModalContent());
              },
              child: Icon(
                Icons.info_outline,
                color: Tokens.colors.neutralDark.s300,
                size: Tokens.spacing.s20,
              ),
            )
          ],
        ),
        SizedBox(height: Tokens.spacing.s16),
        Divider(
          color: Tokens.colors.darkBackground.s50,
          height: 1,
        ),
        SizedBox(height: Tokens.spacing.s16),
        AnimatedBuilder(
          animation: getAutomaticTransferConfig,
          builder: (context, snapshot) {
            return Skeletonizer(
              enabled: getAutomaticTransferConfig.isRunning,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ative a transferência automática',
                          style: Tokens.typography.heading02Medium.copyWith(
                            color: Tokens.colors.neutralDark.s600,
                          ),
                        ),
                        SizedBox(height: Tokens.spacing.s4),
                        Text(
                          'Não se preocupe em fazer transferências manuais para sua conta pessoal. Nós fazemos isso para você automaticamente e ainda reservamos o valor destinado para tributos.',
                          style: Tokens.typography.paragraph02Regular.copyWith(
                            color: Tokens.colors.neutralDark.s500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: Tokens.spacing.s16),
                  Skeletonizer(
                    ignoreContainers: true,
                    enabled: getAutomaticTransferConfig.isRunning,
                    child: CustomSwitch(
                      value:
                          automaticTransferViewModel.isEnabledAutomaticTransfer,
                      onChanged: (value) async {
                        if (value) {
                          await Navigator.pushNamed(
                            context,
                            '/automatic_transfer',
                          );
                        } else {
                          await showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              return TrayWidget(
                                maxHeight: 1.0,
                                minHeight: 0.8,
                                children: [
                                  Text(
                                    'Tem certeza que deseja desativar a transferência automática?',
                                    style: Tokens.typography.heading01Bold
                                        .copyWith(
                                      color: Tokens.colors.neutralDark.s600,
                                    ),
                                  ),
                                  SizedBox(height: Tokens.spacing.s16),
                                  Text(
                                    'Ao desativar a funcionalidade, a transferência não será realizada de forma automática e você deverá fazer manualmente.',
                                    style: Tokens.typography.paragraph01Regular
                                        .copyWith(
                                      color: Tokens.colors.neutralDark.s500,
                                    ),
                                  ),
                                  SizedBox(height: Tokens.spacing.s16),
                                  ButtonWidget(
                                    text:
                                        'Desativar e não simplificar as finanças',
                                    onPressed: () {
                                      Navigator.pop(context);
                                      automaticTransferViewModel
                                          .automaticTransferCommand
                                          .execute(
                                        false,
                                      );

                                      Navigator.of(context).push(
                                        context.createPageUpTransition(
                                          AnimatedBuilder(
                                            animation:
                                                automaticTransferViewModel
                                                    .automaticTransferCommand,
                                            builder: (context, child) {
                                              return LoadingScreen(
                                                listenable:
                                                    automaticTransferViewModel
                                                        .automaticTransferCommand,
                                                command:
                                                    automaticTransferViewModel
                                                        .automaticTransferCommand,
                                                onCallback: () {
                                                  Navigator.of(context).pop();
                                                  viewModel.loadContent();
                                                },
                                                onSuccessTitle:
                                                    'Transferência realizada com sucesso',
                                                onSuccessDescription:
                                                    'O valor foi transferido com sucesso.',
                                                onErrorTitle:
                                                    'Erro ao realizar transferência',
                                                onErrorDescription:
                                                    'Ocorreu um erro ao realizar a transferência.',
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  SizedBox(height: Tokens.spacing.s8),
                                  ButtonWidget(
                                    text: 'Quero continuar a simplificar',
                                    variant: ButtonVariant.ghost,
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                  )
                                ],
                              );
                            },
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        )
      ],
    );
  }
}

class ModalContent extends StatelessWidget {
  const ModalContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Transferência sugerida do saldo',
          style: Tokens.typography.heading02Bold.copyWith(
            color: Tokens.colors.neutral.s500,
          ),
        ),
        SizedBox(height: Tokens.spacing.s16),
        RichText(
          text: TextSpan(
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s500,
            ),
            children: [
              const TextSpan(text: 'A Transferência Sugerida '),
              TextSpan(
                  text:
                      'é uma recomendação para que você deixe, em sua conta, o valor estimado dos tributos ',
                  style: Tokens.typography.paragraph01Bold
                      .copyWith(fontWeight: FontWeight.w500)),
              const TextSpan(text: 'que serão pagos futuramente. '),
              TextSpan(
                  text: 'Ela não é obrigatória, ',
                  style: Tokens.typography.paragraph01Bold
                      .copyWith(fontWeight: FontWeight.w500)),
              const TextSpan(
                  text:
                      'mas ajuda a garantir que os recursos estejam disponíveis no momento do pagamento. '),
              TextSpan(
                  text:
                      'Essa sugestão tem como objetivo apoiar o controle financeiro e evitar imprevistos com as obrigações fiscais.',
                  style: Tokens.typography.paragraph01Bold
                      .copyWith(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}
