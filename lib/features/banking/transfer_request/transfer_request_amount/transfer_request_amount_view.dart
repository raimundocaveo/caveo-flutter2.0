import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../design-system/ui/modal.dart';
import '../../../../shared/utils/currency_input_formatter.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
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

  void updateInputValue(String value);
  void onPressContinue();
  Future<void> loadContent();

  bool get isNationalSimpleOptant;
}

class TransferRequestAmountView extends StatefulWidget {
  final TransferRequestAmountViewModelProtocol viewModel;

  const TransferRequestAmountView({super.key, required this.viewModel});

  @override
  State<TransferRequestAmountView> createState() =>
      _TransferRequestAmountViewState();
}

class _TransferRequestAmountViewState extends State<TransferRequestAmountView> {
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
                builder: (_, _) {
                  if (widget.viewModel.isLoading) {
                    return const LoadingPlaceholder();
                  }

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
                                  horizontal: Tokens.spacing.s24,
                                ),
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
                                  horizontal: Tokens.spacing.s24,
                                ),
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
                                  horizontal: Tokens.spacing.s24,
                                ),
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
                                            color:
                                                Tokens.colors.neutralDark.s300,
                                          ),
                                      decoration: InputDecoration(
                                        hintText: viewModel.inputValue,
                                        hintStyle: Tokens
                                            .typography
                                            .heading02Regular
                                            .copyWith(
                                              color: Tokens
                                                  .colors
                                                  .neutralDark
                                                  .s300,
                                            ),
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color:
                                                Tokens.colors.neutralDark.s300,
                                          ),
                                        ),
                                        focusedBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Tokens.colors.brand.s500,
                                          ),
                                        ),
                                      ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                    ),
                                    SizedBox(height: Tokens.spacing.s4),
                                    Visibility(
                                      visible: viewModel.isNationalSimpleOptant,
                                      child: Text(
                                        'Sugerimos que transfira até ${viewModel.availableBalanceAfterTaxes}',
                                        style: Tokens
                                            .typography
                                            .paragraph02Regular
                                            .copyWith(
                                              color: Tokens
                                                  .colors
                                                  .neutralDark
                                                  .s300,
                                            ),
                                      ),
                                    ),
                                    SizedBox(height: Tokens.spacing.s24),
                                    SizedBox(height: Tokens.spacing.s16),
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
                            builder: (_, _) {
                              return Positioned(
                                bottom: Tokens.spacing.s36,
                                right: Tokens.spacing.s24,
                                child: FloatingActionButton(
                                  disabledElevation: 0,
                                  elevation: 0,
                                  onPressed:
                                      viewModel.isButtonDisabled ||
                                          viewModel.isSubmitting ||
                                          viewModel.isLoading
                                      ? null
                                      : viewModel.onPressContinue,
                                  backgroundColor:
                                      viewModel.isButtonDisabled ||
                                          viewModel.isSubmitting ||
                                          viewModel.isLoading
                                      ? Tokens.colors.darkBackground.s200
                                      : Tokens.colors.brand.s700,
                                  child: viewModel.isSubmitting
                                      ? SizedBox(
                                          width: Tokens.spacing.s24,
                                          height: Tokens.spacing.s24,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  Tokens
                                                      .colors
                                                      .neutralLight
                                                      .s50,
                                                ),
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Icon(
                                          Icons.arrow_forward,
                                          color: Tokens.colors.neutralLight.s50,
                                        ),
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

class MaxTransferBody extends StatelessWidget {
  final TaxSimulateResponse tax;
  const MaxTransferBody({super.key, required this.tax});

  @override
  Widget build(BuildContext context) {
    final totalTaxes = tax.totalTaxes.toMoney();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Reserve um valor para os tributos',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.error,
                size: 18,
                color: Tokens.colors.neutralDark.s500,
              ),
              onPressed: () =>
                  showModal(context: context, body: const ModalContent()),
            ),
          ],
        ),
        Text(
          totalTaxes,
          style: Tokens.typography.paragraph01Medium.copyWith(
            color: Tokens.colors.neutral.s800,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Text(
          'Com base nos tributos previstos referente as notas fiscais emitidas até o momento sugerimos que mantenha esse saldo em conta.',
          style: Tokens.typography.paragraph02Regular.copyWith(
            color: Tokens.colors.neutral.s500,
          ),
        ),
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
                style: Tokens.typography.paragraph01Medium,
              ),
              const TextSpan(text: 'que serão pagos futuramente. '),
              TextSpan(
                text: 'Ela não é obrigatória, ',
                style: Tokens.typography.paragraph01Medium,
              ),
              const TextSpan(
                text:
                    'mas ajuda a garantir que os recursos estejam disponíveis no momento do pagamento. ',
              ),
              TextSpan(
                text:
                    'Essa sugestão tem como objetivo apoiar o controle financeiro e evitar imprevistos com as obrigações fiscais.',
                style: Tokens.typography.paragraph01Medium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
