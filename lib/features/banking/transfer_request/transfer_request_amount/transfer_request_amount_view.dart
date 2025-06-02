import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../shared/utils/currency _input_formatter.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';

abstract class TransferRequestAmountViewModelProtocol with ChangeNotifier {
  String get inputValue;
  bool get isButtonDisabled;
  bool get isSubmitting;
  TextEditingController get textController;
  bool get isLoading;
  String get balance;
  dynamic get taxSimulationResult;
  String get availableBalanceAfterTaxes;

  void updateInputValue(String value);
  void onPressContinue();
  Future<void> loadContent();
}

class TransferRequestAmountView extends StatelessWidget {
  final TransferRequestAmountViewModelProtocol viewModel;

  const TransferRequestAmountView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Transferências',
        body: RefreshIndicator(
          onRefresh: viewModel.loadContent,
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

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
                                padding:
                                    EdgeInsets.symmetric(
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
                                padding:
                                    EdgeInsets.symmetric(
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
                                        enabledBorder:
                                            UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Tokens
                                                  .colors.neutralDark.s300),
                                        ),
                                        focusedBorder:
                                            UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Tokens.colors.brand.s500),
                                        ),
                                      ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                    ),
                                    SizedBox(height: Tokens.spacing.s4),
                                    Text(
                                      'Sugerimos que transfira até ${viewModel.availableBalanceAfterTaxes}',
                                      style: Tokens
                                          .typography.paragraph02Regular
                                          .copyWith(
                                              color:
                                                  Tokens
                                                  .colors.neutralDark.s300),
                                    ),
                                    SizedBox(
                                      height: Tokens.spacing.s24,
                                    ),
                                    const TaxSimulator(),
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
                                  onPressed: viewModel.isButtonDisabled || viewModel.isSubmitting || viewModel.isLoading
                                      ? null
                                      : viewModel.onPressContinue,
                                  backgroundColor: viewModel.isButtonDisabled || viewModel.isSubmitting || viewModel.isLoading
                                      ? Tokens.colors.darkBackground.s200
                                      : Tokens.colors.brandGreen.s600,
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

class TaxSimulator extends StatelessWidget {
  const TaxSimulator({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.simpleCurrency(
        locale: 'pt_BR', decimalDigits: 2, name: '');
    final viewModel = context.watch<TransferRequestAmountViewModelProtocol>();
    final tax = viewModel.taxSimulationResult;
    if (tax == null) {
      return const SizedBox.shrink();
    }
    
    final totalTaxes = currencyFormatter.format(tax.totalTaxes);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(Tokens.spacing.s16, Tokens.spacing.s4,
          Tokens.spacing.s16, Tokens.spacing.s16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Tokens.colors.success.s500),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Reserve um valor para os tributos',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  foreground: Paint()
                    ..shader = LinearGradient(
                      colors: [
                        Tokens.colors.brand.s500,
                        Tokens.colors.success.s500,
                      ],
                    ).createShader(
                      const Rect.fromLTWH(0, 0, 200, 0),
                    ),
                ),
              ),
              IconButton(
                icon: ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return LinearGradient(
                      colors: [
                        Tokens.colors.brand.s500,
                        Tokens.colors.success.s500
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds);
                  },
                  child: const Icon(
                    Icons.error_outline,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
                onPressed: () =>
                    BottomSheetHelper.showSimpleBottomSheet(context: context),
              ),
            ],
          ),
          Text(
            'R\$ $totalTaxes',
            style: Tokens.typography.paragraph01Regular
                .copyWith(color: Tokens.colors.neutral.s800),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Com base nos tributos previstos referente as notas fiscais emitidas até o momento sugerimos que mantenha esse saldo em conta.',
            style: Tokens.typography.paragraph02Regular
                .copyWith(color: Tokens.colors.neutral.s500),
          ),
        ],
      ),
    );
  }
}

class BottomSheetHelper {
  static Future<bool> showSimpleBottomSheet({
    required BuildContext context,
  }) async {
    return await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return const BottomSheetHelperContent();
      },
    ).then((value) => value ?? false);
  }
}

class BottomSheetHelperContent extends StatelessWidget {
  const BottomSheetHelperContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close, size: 20),
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ),
          RichText(
            text: TextSpan(
              style: Tokens.typography.heading02Bold,
              children: [
                const TextSpan(
                  text: 'Transferência sugerida ',
                  style: TextStyle(color: Colors.black),
                ),
                TextSpan(
                  text: 'do saldo',
                  style: TextStyle(color: Tokens.colors.brand.s500),
                ),
              ],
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
                    style: Tokens.typography.paragraph01Bold),
                const TextSpan(text: 'que serão pagos futuramente. '),
                TextSpan(
                    text: 'Ela não é obrigatória, ',
                    style: Tokens.typography.paragraph01Bold),
                const TextSpan(
                    text:
                        'mas ajuda a garantir que os recursos estejam disponíveis no momento do pagamento. '),
                TextSpan(
                    text:
                        'Essa sugestão tem como objetivo apoiar o controle financeiro e evitar imprevistos com as obrigações fiscais.',
                    style: Tokens.typography.paragraph01Bold),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
