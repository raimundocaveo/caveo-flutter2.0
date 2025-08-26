import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/icon_button.dart';
import '../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../domain/value-object/invoice_description.dart';
import '../../viewmodel/invoice_form_viewmodel.dart';

class InvoiceDescriptionScreen extends StatefulWidget {
  const InvoiceDescriptionScreen({super.key});

  @override
  State<InvoiceDescriptionScreen> createState() =>
      _InvoiceDescriptionScreenState();
}

class _InvoiceDescriptionScreenState extends State<InvoiceDescriptionScreen> {
  final TextEditingController _valueController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _wasEdited = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _valueController.value = TextEditingValue(
        text: context
            .read<InvoiceFormViewModel>()
            .invoice
            .description
            .description,
      );

      setState(() {
        _formKey.currentState?.validate();
        _wasEdited = _valueController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _valueController.dispose();
    _formKey.currentState?.dispose();
    _wasEdited = false;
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
              'Adicione uma descrição a nota fiscal',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Insira aqui a descrição da nota',
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            OutlineTextInput(
              minLines: 4,
              maxLength: 255,
              maxLines: 8,
              controller: _valueController,
              onChanged: (value) {
                if (!_wasEdited) {
                  setState(() => _wasEdited = true);
                }
                invoiceViewModel.updateDescription(value);
                setState(() {});
              },
              validator: (value) {
                if (!_wasEdited) return null;
                try {
                  InvoiceDescriptionValueObject.create(
                    value ?? '',
                  );
                  return null;
                } on ArgumentError catch (e) {
                  return e.message;
                } on Object {
                  return 'Valor inválido';
                }
              },
              keyboardType: TextInputType.multiline,
              hintText:
                  'Serviços médicos prestados durante o período de  xx/2025. Pagamento para o PIX: 000.000.000/0001-01.',
            )
          ],
        ),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.miniEndDocked,
        floatingActionButton: IconButtonWidget(
          icon: const Icon(
            Icons.arrow_forward_outlined,
          ),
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

            Navigator.of(context).pushNamed(AppRoutes.invoiceReview);
          },
        ),
      ),
    );
  }
}
