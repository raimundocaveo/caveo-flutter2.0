import 'package:flutter/material.dart';
import '../../../shared/models/myself_model.dart';
import '../../billing_chart/bar_chart/bar_chart_view.dart';
import '../../billing_chart/billing_chart/billing_chart_view.dart';
import 'home_header_widget.dart';
import 'home_main_content.dart';

abstract class HomeViewModelProtocol with ChangeNotifier {
  String get crm;
  bool get isLoading;
  String get username;
  int get currentChart;
  String get avatarLink;
  bool get isVisibleMoney;
  bool get isLoadingChart;
  bool get hasDigitalBank;
  num get totalNotificationsUnread;
  int? get counterTaxes;
  double get cadastralStatus;
  BusinessProfile get businessProfile;
  PageController get pageController;
  BarChartViewModelProtocol get barChartViewModel;
  BillingChartViewModeProtocol get billingChartViewModel;
  VoidCallback get showDialog;
  String get expirationInvoiceDate;
  bool get userHasBankingAccount;
  bool get userHasActiveBankingAccount;
  String get enterpriseId;
  bool get hasPixKey;
  double get totalPendingTaxes;
  double get totalIssuedInvoices;
  String issuedInvoicesLabel();
  String get nextTaxDueDate;
  String pendingTaxesLabel();

  void didTapMenu();
  void refreshChart();
  void didTapTaxes();
  void didTapStatements();
  void didTapServices();
  void didTapInvoices();
  void didTapTransfers();
  void didTapSecretMoney();
  void didTapMonthClosure();
  void didTapMonthlyReport();
  void didTapBankStatement();
  void onChartChange(int page);
  void didTapNotifactions();
}

class HomeView extends StatelessWidget {
  final HomeViewModelProtocol viewModel;

  const HomeView({required this.viewModel, super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Scaffold(
            extendBody: true,
            body: RefreshIndicator(
              onRefresh: () async => viewModel.refreshChart(),
              child: LayoutBuilder(
                builder: (_, constraints) {
                  return AnimatedBuilder(
                    animation: viewModel,
                    builder: (_, __) {
                      return SafeArea(
                        child: SingleChildScrollView(
                          child: Column(children: [
                            HomeHeaderWidget(
                              viewModel: viewModel,
                            ),
                            HomeMainContent(vm: viewModel)
                          ]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          );
        });
  }
}
