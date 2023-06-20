import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/components/empty_state.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/recent_item.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/invoice_item_view.dart';
import '../components/invoice_item_view_model.dart';
import '../models/monthly_invoice_range.dart';

abstract class InvoiceListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isButtonLoading;
  String get recentInvoiceTitle;
  String get recentInvoiceSubTitle;
  List<InvoiceItemViewModel> get invoiceViewModels;

  void getInvoices();
  void getRecentInvoices();
  void didTapActivation();
  void didTapRegisterInvoice();
  void didTapInvoiceItem(MonthlyInvoiceRange monthRange);
  void didTapRecentInvoice();
}

class InvoiceListView extends StatelessWidget {
  final InvoiceListViewModelProtocol viewModel;

  const InvoiceListView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return DefaultNewScaffold(
      title: l10n.invoiceTitle,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              _recentInvoiceWidget(l10n),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  l10n.invoiceLabel,
                  style: AppFonts.golosTextRegular(14, AppColors.grey),
                ),
              ),
              Expanded(
                flex: 10,
                child: _listOfInvoicesWidget(l10n),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RoundedButton(
                  flat: true,
                  flatColor: AppColors.green,
                  label: l10n.invoiceInputTitle,
                  loading: viewModel.isButtonLoading,
                  onPressed: viewModel.didTapRegisterInvoice,
                  textStyle: AppFonts.golosTextMedium(16, AppColors.white),
                ),
              ),
              const Spacer(),
            ],
          );
        },
      ),
    );
  }

  Widget _recentInvoiceWidget(Localization l10n) {
    if (viewModel.recentInvoiceTitle.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            l10n.invoiceRecentLabel,
            style: AppFonts.golosTextRegular(
              14,
              AppColors.grey,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RecentItem(
            title: viewModel.recentInvoiceTitle,
            subtitle: viewModel.recentInvoiceSubTitle,
            onTap: viewModel.didTapRecentInvoice,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _listOfInvoicesWidget(Localization l10n) {
    if (viewModel.invoiceViewModels.isEmpty) {
      return EmptyState(
        message: l10n.invoiceEmptyListMessage,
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

    return InvoiceItemView(viewModel: invoiceViewModel);
  }
}
