import 'package:flutter/material.dart';

import '../../../shared/components/empty_state.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/invoice_item_view.dart';
import '../components/invoice_item_view_model.dart';

abstract class InvoiceListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isButtonLoading;
  List<InvoiceItemViewModel> get invoiceViewModels;

  void getInvoices();
  void didTapActivation();
  void didTapRegisterInvoice();
  void didTapInvoiceItem(Map<String, dynamic> args);
}

class InvoiceListView<ViewModel extends InvoiceListViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final _l10n = Localize.instance.l10n;

  InvoiceListView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultScaffold(
      title: _l10n.invoiceTitle,
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return RoundedButton(
            loading: viewModel.isButtonLoading,
            label: _l10n.invoiceInputTitle,
            onPressed: viewModel.didTapRegisterInvoice,
          );
        },
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                child: Text(
                  _l10n.invoiceLabel,
                  style: ApplicationTypography.segoeRegular(
                    14,
                    ApplicationColors.grey,
                  ),
                ),
              ),
              Expanded(child: _listOfInvoicesWidget()),
            ],
          );
        },
      ),
    );
  }

  Widget _listOfInvoicesWidget() {
    if (viewModel.invoiceViewModels.isEmpty) {
      return EmptyState(
        message: _l10n.invoiceEmptyListMessage,
        onRefresh: () async {
          viewModel.getInvoices();
        },
      );
    }

    return ListView.builder(
      itemBuilder: _invoiceItemBuilder,
      itemCount: viewModel.invoiceViewModels.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  Widget _invoiceItemBuilder(BuildContext context, int index) {
    final invoiceViewModel = viewModel.invoiceViewModels.elementAt(index);

    return InvoiceItemView(viewModel: invoiceViewModel, onPressed: viewModel.didTapInvoiceItem);
  }
}
