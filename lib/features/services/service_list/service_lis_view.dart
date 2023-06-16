import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../../invoice/invoice_list/components/recent_invoice_item.dart';

abstract class ServiceListViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get recentServiceTitle;
  String get recentServiceSubtitle;

  void didTapRecentService();
}

class ServiceListView extends StatelessWidget {
  final ServiceListViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  ServiceListView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              _recentInvoiceWidget(),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  l10n.invoiceLabel,
                  style: AppFonts.golosTextRegular(14, AppColors.grey),
                ),
              ),
              Expanded(
                flex: 10,
                // child: _listOfInvoicesWidget(),
                child: Container(),
              ),
              const Spacer(),
            ],
          );
        },
      ),
    );
  }

  Widget _recentInvoiceWidget() {
    if (viewModel.recentServiceTitle.isEmpty) return const SizedBox.shrink();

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
          child: RecentInvoiceItem(
            title: viewModel.recentServiceTitle,
            subtitle: viewModel.recentServiceSubtitle,
            onTap: viewModel.didTapRecentService,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

//   Widget _listOfInvoicesWidget() {
//     if (viewModel.invoiceViewModels.isEmpty) {
//       return EmptyState(
//         message: l10n.invoiceEmptyListMessage,
//         onRefresh: () async {
//           viewModel.getInvoices();
//         },
//       );
//     }

//     return ListView.builder(
//       itemBuilder: _invoiceItemBuilder,
//       itemCount: viewModel.invoiceViewModels.length,
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//     );
//   }

//   Widget _invoiceItemBuilder(BuildContext context, int index) {
//     final invoiceViewModel = viewModel.invoiceViewModels.elementAt(index);

//     return InvoiceItemView(
//       viewModel: invoiceViewModel,
//       onPressed: viewModel.didTapInvoiceItem,
//     );
//   }
}
