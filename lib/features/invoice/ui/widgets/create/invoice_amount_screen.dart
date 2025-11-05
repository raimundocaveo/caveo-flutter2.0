import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/icon_button.dart';
import '../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../shared/utils/currency_input_formatter.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/extensions/double_formatter.dart';
import '../../../../../support/extensions/string_formatter.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../net_income/ui/net_income_viewmodel.dart';
import '../../../../net_income/ui/net_income_widget.dart';
import '../../../domain/value-object/invoice_amout.dart';
import '../../viewmodel/invoice_form_viewmodel.dart';

class InvoiceAmountScreen extends StatefulWidget {
  const InvoiceAmountScreen({super.key});

  @override
  State<InvoiceAmountScreen> createState() => _InvoiceAmountScreenState();
}

class _InvoiceAmountScreenState extends State<InvoiceAmountScreen> {
  final TextEditingController _valueController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isValid = false;

  late final NetIncomeViewModel netIncomeViewModel;
  bool _wasEdited = false;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    netIncomeViewModel = Provider.of<NetIncomeViewModel>(
      context,
      listen: false,
    );

    const debounceDuration = Duration(milliseconds: 350);
    Timer? debounceTimer;

    _valueController.addListener(() {
      if (!netIncomeViewModel.isNationalSimpleOptant()) return;

      if (debounceTimer?.isActive ?? false) debounceTimer!.cancel();
      debounceTimer = Timer(debounceDuration, () {
        final total = _valueController.value.text.moneyToDouble();
        if (total <= 0) return;

        netIncomeViewModel.simulateCommand.execute(total);
      });
    });

    _focusNode.addListener(() {
      if (!netIncomeViewModel.isNationalSimpleOptant()) return;

      if (!_focusNode.hasFocus) {
        _valueController.value = TextEditingValue(
          text: context
              .read<InvoiceFormViewModel>()
              .invoice
              .amount
              .value
              .toMoney(),
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!netIncomeViewModel.isNationalSimpleOptant()) return;

      _valueController.value = TextEditingValue(
        text:
            context.read<InvoiceFormViewModel>().invoice.amount.value.toMoney(),
      );

      final total = _valueController.value.text.moneyToDouble();
      if (total <= 0) return;

      context.read<NetIncomeViewModel>().simulateCommand.execute(total);

      setState(() {
        _isValid = _formKey.currentState?.validate() ?? false;
      });
    });
  }

  @override
  void dispose() {
    _valueController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();
    final netIncomeViewModel = context.watch<NetIncomeViewModel>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Form(
        key: _formKey,
        child: ScrollableScaffold(
          iconGoBack: invoiceViewModel.formMode == FormMode.edit
              ? Icons.close
              : Icons.arrow_back,
          title: 'Emitir nota fiscal',
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informe o valor da nota fiscal',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              UnderlineTextInput(
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                controller: _valueController,
                hintText: 'R\$ 0,00',
                rightIcon: const Icon(Icons.close),
                onChanged: (value) {
                  if (!_wasEdited) {
                    setState(() => _wasEdited = true);
                  }
                  invoiceViewModel.updateAmount(value);
                  _isValid = _formKey.currentState?.validate() ?? false;
                  setState(() {});
                },
                validator: (value) {
                  if (!_wasEdited) return null;
                  try {
                    InvoiceAmountValueObject.create(
                      value?.moneyToDouble() ?? 0,
                    );
                    return null;
                  } on ArgumentError catch (e) {
                    return e.message;
                  } on Object {
                    return 'Valor inválido';
                  }
                },
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  CurrencyInputFormatter(),
                ],
                onTapIcon: () {
                  _valueController.clear();
                  invoiceViewModel.updateAmount('0');
                },
              ),
              SizedBox(height: Tokens.spacing.s4),
              Text(
                'Valor da nota fiscal',
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Tokens.colors.neutral.s600,
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Visibility(
                visible: invoiceViewModel.invoice.amount.value >= 1 &&
                    netIncomeViewModel.isNationalSimpleOptant(),
                child: const NetIncomeWidget(),
              )
            ],
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.miniEndFloat,
          floatingActionButton: AnimatedBuilder(
            animation: netIncomeViewModel.simulateCommand,
            builder: (context, snapshot) {
              return IconButtonWidget(
                icon: const Icon(
                  Icons.arrow_forward_outlined,
                ),
                isLoading: netIncomeViewModel.simulateCommand.value.isRunning,
                isDisabled:
                    netIncomeViewModel.simulateCommand.value.isRunning ||
                        !_isValid,
                onPressed: () {
                  final vm =
                      Provider.of<InvoiceFormViewModel>(context, listen: false);

                  if (vm.formMode == FormMode.edit) {
                    context.pop();
                    return;
                  }

                  if (vm.formMode == FormMode.duplicate) {
                    Navigator.of(context)
                        .pushNamed(AppRoutes.invoiceDuplicateReview);
                    return;
                  }

                  Navigator.of(context).pushNamed(AppRoutes.invoiceDescription);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
