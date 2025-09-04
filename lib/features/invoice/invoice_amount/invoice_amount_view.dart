import 'dart:async';
import 'dart:ffi';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/alert/alert.dart';
import '../../../design-system/ui/button.dart';
import '../../../shared/utils/currency _input_formatter.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../../banking/use_cases/tax_simulator_use_case.dart';
import '../../banking/use_cases/tax_simulator_without_billing_use_case.dart';

abstract class InvoiceAmountViewModelProtocol with ChangeNotifier {
  bool get isButtonDisabled;
  bool get isLoading;
  String get clientName;
  String get invoiceAmount;
  TextEditingController get controller;

  void didTapNextStep();
  void updateInvoiceAmount(String amount);
  void updateNSFE(double amount);

  ValueNotifier<bool> get shouldShowTaxSimulation;
  ValueNotifier<TaxSimulateResponse?> get taxSimulationResult;
  ValueNotifier<bool> get isNationalSimpleOptantNotifier;
}

class _MergedNotifier extends ValueNotifier<bool> {
  final List<ValueListenable<bool>> _notifiers;
  final bool Function(List<bool>) _combine;

  _MergedNotifier(this._notifiers, this._combine)
      : super(_combine(_notifiers.map((n) => n.value).toList())) {
    for (final notifier in _notifiers) {
      notifier.addListener(_update);
    }
  }

  void _update() {
    value = _combine(_notifiers.map((n) => n.value).toList());
  }

  @override
  void dispose() {
    for (final notifier in _notifiers) {
      notifier.removeListener(_update);
    }
    super.dispose();
  }
}

class InvoiceAmountView extends StatefulWidget {
  final InvoiceAmountViewModelProtocol viewModel;

  const InvoiceAmountView({super.key, required this.viewModel});

  @override
  State<InvoiceAmountView> createState() => _InvoiceAmountViewState();
}

class _InvoiceAmountViewState extends State<InvoiceAmountView> {
  Timer? _debounce;

  void _onTextChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      widget.viewModel.updateInvoiceAmount(value);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.invoiceAmountBuildInvoiceLabel,
      body: DefaultScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AnimatedBuilder(
            animation: widget.viewModel,
            builder: (_, __) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      l10n.invoiceAmountWhatValueLabel,
                      style: AppFonts.golosTextSemiBold(16, AppColors.black),
                    ),
                  ),
                  Row(
                    children: [
                      const SvgViewer(assetPath: Constants.icCompanyPath),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(
                          widget.viewModel.clientName,
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.golosTextRegular(14, AppColors.black),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 32),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.invoiceAmountDigitAmountInputHint,
                        style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: widget.viewModel.controller,
                        keyboardType: TextInputType.number,
                        onChanged: _onTextChanged,
                        style:
                            AppFonts.golosTextRegular(14, AppColors.darkGrey),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          CurrencyInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          hintText: l10n.invoiceAmountCurrencyInputHint,
                          hintStyle: AppFonts.golosTextRegular(
                              14, AppColors.lightGrey04),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: AppColors.lightGrey04.withOpacity(0.5)),
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: AppColors.blueHight.withOpacity(0.5)),
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ValueListenableBuilder<bool>(
                        valueListenable: _MergedNotifier(
                          [
                            widget.viewModel.isNationalSimpleOptantNotifier,
                            widget.viewModel.shouldShowTaxSimulation,
                          ],
                          (values) => values.any((v) => v),
                        ),
                        builder: (context, isNationalSimpleOptant, child) {
                          if (!widget
                              .viewModel.isNationalSimpleOptantNotifier.value) {
                            return const SizedBox.shrink();
                          }

                          final shouldShowTaxSimulation =
                              widget.viewModel.shouldShowTaxSimulation.value &&
                                  widget.viewModel.taxSimulationResult.value !=
                                      null;

                          if (shouldShowTaxSimulation) {
                            return TaxSimulator(
                              isLoading: widget.viewModel.isLoading,
                              data: widget.viewModel.taxSimulationResult.value!,
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ),
                  const Spacer(),
                  SafeArea(
                      child: ButtonWidget(
                    onPressed: widget.viewModel.didTapNextStep,
                    text: l10n.invoiceAmountContinueInputTitle,
                    isDisabled: widget.viewModel.isButtonDisabled,
                    isLoading: widget.viewModel.isLoading,
                  )),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class TaxSimulator extends StatelessWidget {
  final TaxSimulateResponse data;
  final bool isLoading;

  const TaxSimulator({
    super.key,
    required this.data,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.simpleCurrency(
        locale: 'pt_BR', decimalDigits: 2, name: '');
    final value = currencyFormatter.format(data.value);
    final netIncome = currencyFormatter.format(data.netIncome);
    final totalTaxes = currencyFormatter.format(data.totalTaxes);
    final now = DateTime.now();
    final dueDate = DateTime(now.year, now.month + 1, 20);
    final formattedDueDate = DateFormat('MM/yyyy').format(dueDate);

    return Alert(
      type: AlertType.success,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Esta é apenas uma simulação',
            style: Tokens.typography.paragraph01Bold.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Para garantir previsibilidade no pagamento dos seus tributos, consideramos o seu faturamento mensal juntamente com o valor da nota fiscal.',
            style: Tokens.typography.paragraph02Regular
                .copyWith(color: Tokens.colors.neutral.s500),
          ),
          SizedBox(height: Tokens.spacing.s8),
          _simulatorRow(
            isLoading ? Icons.hourglass_empty : Icons.monetization_on_outlined,
            'Valor da nota',
            'R\$ $value',
          ),
          _simulatorRow(isLoading ? Icons.hourglass_empty : Icons.feed_outlined,
              'Tributos desta nota fiscal', 'R\$ $totalTaxes'),
          _simulatorRow(
            isLoading ? Icons.hourglass_empty : Icons.savings_outlined,
            'Total a receber',
            'R\$ $netIncome',
          ),
          _simulatorRow(
            isLoading ? Icons.hourglass_empty : Icons.calendar_today_outlined,
            'Seus tributos vencem em',
            formattedDueDate,
          ),
        ],
      ),
    );
  }
}

Widget _simulatorRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Icon(icon, color: Tokens.colors.neutral.s400),
              const SizedBox(width: 8),
              Text(label,
                  style: Tokens.typography.paragraph01Regular
                      .copyWith(color: Tokens.colors.neutral.s500)),
            ],
          ),
        ),
        Text(value,
            style: Tokens.typography.paragraph01Bold
                .copyWith(color: Tokens.colors.neutral.s500)),
      ],
    ),
  );
}
