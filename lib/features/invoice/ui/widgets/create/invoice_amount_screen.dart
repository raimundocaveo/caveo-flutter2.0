import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../shared/utils/currency _input_formatter.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/extensions/double_formatter.dart';
import '../../../../../support/extensions/string_formatter.dart';
import '../../../../../support/utils/app_routes.dart';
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
  bool _wasEdited = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _valueController.value = TextEditingValue(
        text:
            context.read<InvoiceFormViewModel>().invoice.amount.value.toMoney(),
      );
      setState(() {
        _formKey.currentState?.validate();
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

    return Form(
      key: _formKey,
      child: ScrollableScaffold(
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
              keyboardType: TextInputType.number,
              controller: _valueController,
              hintText: 'R\$ 0,00',
              rightIcon: const Icon(Icons.close),
              onChanged: (value) {
                if (!_wasEdited) {
                  setState(() => _wasEdited = true);
                }
                invoiceViewModel.updateAmount(value);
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
              onTapIcon: () => _valueController.clear(),
            ),
            SizedBox(height: Tokens.spacing.s4),
            Text(
              'Valor da nota fiscal',
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s600,
              ),
            ),
          ],
        ),
        floatingFooter: ButtonWidget(
          isDisabled: !_wasEdited || _formKey.currentState?.validate() == false,
          onPressed: () {
            final vm =
                Provider.of<InvoiceFormViewModel>(context, listen: false);

            if (vm.formMode == FormMode.review) {
              Navigator.of(context).popUntil(
                ModalRoute.withName(AppRoutes.invoiceReview),
              );
              return;
            }

            if (vm.formMode == FormMode.edit) {
              Navigator.of(context).popUntil(
                ModalRoute.withName(AppRoutes.invoiceEditReview),
              );
              return;
            }

            if (vm.formMode == FormMode.duplicate) {
              Navigator.of(context).pushNamed(AppRoutes.invoiceDuplicateReview);
              return;
            }

            Navigator.of(context).pushNamed(AppRoutes.invoiceDescription);
          },
          text: 'Continuar',
        ),
      ),
    );
  }
}
