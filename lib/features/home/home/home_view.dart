import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/components/floating_button_caveo.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../../support/components/large_button.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../banking/tax_simulator/tax_simulator_view.dart';
import '../../billing_chart/bar_chart/bar_chart_view.dart';
import '../../billing_chart/billing_chart/billing_chart_view.dart';
import '../components/bottom_app_bar_item.dart';
import '../components/chart_indicator.dart';
import '../components/menu_outlined_button.dart';
import '../components/user_resume.dart';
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
            appBar: AppBar(
              title: Text(viewModel.username),
            ),
            body: RefreshIndicator(
              onRefresh: () async => viewModel.refreshChart(),
              child: LayoutBuilder(
                builder: (_, constraints) {
                  return AnimatedBuilder(
                    animation: viewModel,
                    builder: (_, __) {
                      return const SingleChildScrollView(
                        child: Column(
                            children: [HomeHeaderWidget(), HomeMainContent()]),
                      );
                    },
                  );
                },
              ),
            ),
          );
        });
  }

  Widget _showChartWidget({required double chartWidth}) {
    if (viewModel.isLoadingChart) {
      return SizedBox.square(
        dimension: chartWidth,
        child: const CircularProgressIndicator(
          strokeWidth: 8,
          color: ApplicationColors.lightGrey80,
        ),
      );
    }

    return Column(
      children: [
        Expanded(
            child: PageView(
          controller: viewModel.pageController,
          onPageChanged: viewModel.onChartChange,
          children: [
            BillingChartView(viewModel: viewModel.billingChartViewModel),
            BarChartView(viewModel: viewModel.barChartViewModel),
          ],
        ))
      ],
    );
  }
}
