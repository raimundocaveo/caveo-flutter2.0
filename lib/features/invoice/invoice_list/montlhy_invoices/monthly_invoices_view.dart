import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../design-system/tokens.dart';
import '../../../../models/invoice.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/enums/invoice_status.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/utils/localize.dart';
import '../../models/monthly_invoice_tab.dart';
import 'components/monthly_invoice_list/monthly_invoice_list_view.dart';
import 'components/monthly_invoice_list/monthly_invoice_list_view_model.dart';

abstract class MonthlyInvoicesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get subtitle;
  List<MonthlyInvoiceTab> get tabs;
  void Function()? onTapNewInvoice;
  void Function(Invoice invoice)? onTapInvoiceItem;
  void Function(Localization l10n, String error)? onFailure;

  void getInvoices();
  MonthlyInvoiceListViewModel getInvoiceListViewModel({InvoiceStatus? status});
}

class MonthlyInvoicesView extends StatelessWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;

  final TabController tabController;

  const MonthlyInvoicesView({
    super.key,
    required this.viewModel,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return DefaultNewScaffold(
      title: l10n.invoicesTitle,
      subtitle: viewModel.subtitle,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          backgroundColor: Tokens.colors.brand.s700,
          onPressed: () {
            viewModel.onTapNewInvoice?.call();
          },
          child: const Icon(
            Icons.add,
            size: 34,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 32),
          TabBar(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            isScrollable: true,
            controller: tabController,
            labelColor: Tokens.colors.brand.s700,
            unselectedLabelColor: Tokens.colors.neutralDark.s500,
            indicatorColor: Tokens.colors.brand.s700,
            tabs: viewModel.tabs.map((tab) => Tab(text: tab.name)).toList(),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: AnimatedBuilder(
              animation: viewModel,
              builder: ((_, __) {
                if (viewModel.isLoading) return const LoadingPlaceholder();
                return TabBarView(
                  controller: tabController,
                  children: viewModel.tabs.map((tab) {
                    final tabViewModel = viewModel.getInvoiceListViewModel(status: tab.status);
                    return MonthlyInvoiceListView(viewModel: tabViewModel);
                  }).toList(),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
