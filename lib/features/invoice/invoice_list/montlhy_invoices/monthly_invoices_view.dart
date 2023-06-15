import 'package:flutter/material.dart';

import '../../../../shared/models/fatura_model.dart';
import '../../../../shared/screens/forms/fatura/faturar_form.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/localize.dart';
import '../../models/monthly_invoice_tab.dart';
import 'components/monthly_invoice_list/monthly_invoice_list_view.dart';
import 'components/monthly_invoice_list/monthly_invoice_list_view_model.dart';

abstract class MonthlyInvoicesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get month;
  String get year;
  List<MonthlyInvoiceTab> get tabs;
  void Function(Fatura invoice)? onTapInvoiceItem;
  void Function(String error)? onFailure;

  void getInvoices();
  String getInvoiceIcon(String invoiceStatus);
  MonthlyInvoiceListViewModel getInvoiceListViewModel({String? status});
}

class MonthlyInvoicesView extends StatelessWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;
  final TabController tabController;

  MonthlyInvoicesView({
    super.key,
    required this.viewModel,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.invoicingTitle,
      subTitle: l10n.invoiceDateSubtitleLabel(viewModel.month, viewModel.year),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const FaturarForm()));
          },
          child: const Icon(Icons.add),
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 32),
                child: TabBar(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  isScrollable: true,
                  labelColor: AppColors.blue01,
                  indicatorColor: AppColors.baseBlue01,
                  labelStyle: AppFonts.golosTextBold(14, AppColors.blue01),
                  unselectedLabelColor: AppColors.lightGrey,
                  unselectedLabelStyle: AppFonts.golosTextMedium(14, AppColors.lightGrey),
                  controller: tabController,
                  tabs: viewModel.tabs.map((tab) => Text(tab.name)).toList(),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: viewModel.tabs.map((tab) {
                    final tabViewModel = viewModel.getInvoiceListViewModel(status: tab.status);
                    return MonthlyInvoiceList(viewModel: tabViewModel);
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
