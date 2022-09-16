import 'package:flutter/material.dart';

import '../../../shared/components/form_view.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/fatura_model.dart';
import '../../../shared/screens/forms/fatura/fatura_resumo_header.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import 'invoice_date_view_model.dart';

abstract class InvoiceDateViewModelProtocol extends ChangeNotifier {
  Fatura get invoiceResume;
  DateMode get radioState;

  void didTapNextStep();
  void changeStatus(DateMode mode);
  void changeDateBilling(DateTime date);
}

class InvoiceDateView<ViewModel extends InvoiceDateViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const InvoiceDateView({Key key, this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    var _date = DateTime.now();

    return FormView(
      pageTitle: l10n.invoiceLabel,
      title: l10n.chooseTheDateYouWantToBill,
      content: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FaturaResumoHeader(fatura: viewModel.invoiceResume),
            const SizedBox(height: 30),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.billNowLabel,
                          style: ApplicationTypography.segoeRegularLightGray01(16),
                        ),
                        Radio<DateMode>(
                          value: DateMode.now,
                          groupValue: viewModel.radioState,
                          onChanged: (date) {
                            viewModel.changeStatus(date);
                            _date = DateTime.now();
                          },
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(l10n.chooseADateLabel, style: ApplicationTypography.segoeRegularLightGray01(16)),
                        Radio<DateMode>(
                          value: DateMode.future,
                          groupValue: viewModel.radioState,
                          onChanged: (date) async {
                            viewModel.changeStatus(date);
                            _date = await _showPicker(context);
                            viewModel.changeDateBilling(_date);
                          },
                        )
                      ],
                    ),
                  ],
                );
              },
            )
          ],
        ),
      ),
      floatingActionButton: Container(
        padding: const EdgeInsets.only(left: 32),
        child: RoundedButton(
          label: l10n.continueLabel,
          onPressed: () async {
            _date ??= await _showPicker(context);
            viewModel.changeDateBilling(_date);
            viewModel.didTapNextStep();
          },
        ),
      ),
    );
  }

  Future<DateTime> _showPicker(BuildContext context) async {
    final date = await showDatePicker(
      locale: const Locale('pt'),
      context: context,
      lastDate: DateTime(2030),
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
    );
    return date;
  }
}
