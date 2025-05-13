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
    final l10n = Localize.instance.l10n;

    return AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Scaffold(
            appBar: AppBar(
              elevation: 0,
              toolbarHeight: 100,
              backgroundColor: Colors.transparent,
              automaticallyImplyLeading: false,
              flexibleSpace: ClipPath(
                clipper: RoundedBottomPath(curve: 20),
                child: Container(
                  color: ApplicationColors.blueHight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            UserResume(
                              subtitle: viewModel.crm,
                              onTap: viewModel.didTapMenu,
                              isLoading: viewModel.isLoading,
                              avatarLink: viewModel.avatarLink,
                              title: l10n.defaultHelloLabel(viewModel.username),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  onPressed: viewModel.didTapSecretMoney,
                                  icon: SvgPicture.asset(
                                    height: 16,
                                    Constants.icOpenEyePath,
                                  ),
                                ),
                                badges.Badge(
                                  showBadge: viewModel.totalNotificationsUnread > 0,
                                  position: badges.BadgePosition.topEnd(top: 2, end: 6),
                                  badgeContent: Text(
                                    viewModel.totalNotificationsUnread.toString(),
                                    style: const TextStyle(
                                      color: ApplicationColors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: viewModel.didTapNotifactions,
                                    icon: SvgPicture.asset(
                                      height: 20,
                                      Constants.icBellPath,
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            body: RefreshIndicator(
              onRefresh: () async => viewModel.refreshChart(),
              child: LayoutBuilder(
                builder: (_, constraints) {
                  return AnimatedBuilder(
                    animation: viewModel,
                    builder: (_, __) {
                      return ListView(
                        children: [
                          const SizedBox(height: 36),
                          DecoratedBox(
                              decoration: const BoxDecoration(
                                color: ApplicationColors.transparent
                              ),
                              child: SizedBox(
                              height: constraints.maxWidth - (20 * 4),
                              width: constraints.maxWidth - (24 * 4),
                              child: AnimatedSwitcher(
                                duration: const Duration(seconds: 1),
                                child: _showChartWidget(chartWidth: constraints.maxWidth - (24 * 4)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: ChartIndicator(currentChart: viewModel.currentChart),
                          ),
                          const SizedBox(height: 4),
                          LargeButton(
                            onTap: viewModel.didTapMonthClosure,
                            label: l10n.homeViewMonthlyClosureLabel,
                          ).visibility(viewModel.hasDigitalBank),
                          Center(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 16).visibility(viewModel.userHasBankingAccount),
                                  MenuOutlinedButton(
                                    label: 'Pix',
                                    onTap: viewModel.didTapTransfers,
                                    iconPath: Constants.icPix,
                                  ).visibility(viewModel.userHasBankingAccount),
                                  const SizedBox(width: 8),
                                  MenuOutlinedButton(
                                    label: l10n.invoicesTitle,
                                    onTap: viewModel.didTapInvoices,
                                    iconPath: Constants.icPaperMoneyPath,
                                  ),
                                  const SizedBox(width: 8),
                                  MenuOutlinedButton(
                                    label: 'Simulador de tributos',
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const TaxSimulatorPage()),
                                    ),
                                    iconPath: Constants.calculatorIcon,
                                  ),
                                  const SizedBox(width: 8)
                                      .visibility(viewModel.hasDigitalBank),
                                  MenuOutlinedButton(
                                    label: l10n.homeViewBankStatementLabel,
                                    iconPath: Constants.icDolarPath,
                                    onTap: viewModel.didTapBankStatement,
                                  ).visibility(viewModel.hasDigitalBank),
                                  const SizedBox(width: 8),
                                  MenuOutlinedButton(
                                    label: l10n.homeViewTaxesLabel,
                                    onTap: viewModel.didTapTaxes,
                                    iconPath: Constants.icDolarPath,
                                    notifications: viewModel.counterTaxes,
                                  ),
                                  const SizedBox(width: 8),
                                  MenuOutlinedButton(
                                    label: l10n.homeViewExtratosLabel,
                                    onTap: viewModel.didTapStatements,
                                    iconPath: Constants.icReceipt,
                                  ).visibility(viewModel.userHasBankingAccount),
                                  const SizedBox(width: 8).visibility(viewModel.userHasBankingAccount),
                                  MenuOutlinedButton(
                                    label: l10n.homeViewServicesLabel,
                                    onTap: viewModel.didTapServices,
                                    iconPath: Constants.icDocumentPath,
                                  ),
                                  const SizedBox(width: 8),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: FloatingButtonCaveo(
              cadastralStatus: viewModel.cadastralStatus,
              businessProfile: viewModel.businessProfile,
              showDialog: viewModel.showDialog,
            ),
            bottomNavigationBar: BottomAppBar(
              notchMargin: 8,
              padding: const EdgeInsets.only(top: 16),
              shape: const CircularNotchedRectangle(),
              color: ApplicationColors.backgroundAppBarDefault,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      BottomAppBarItem(
                        label: l10n.homeViewStartLabel,
                        iconPath: Constants.icHomePath,
                      ),
                      BottomAppBarItem(
                        label: l10n.homeViewShortcutLabel,
                      ),
                      BottomAppBarItem(
                        label: l10n.homeViewReportLabel,
                        iconPath: Constants.icPizzaChartPath,
                        onTap: viewModel.didTapMonthlyReport,
                      )
                    ],
                  ),
                ],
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
          )
        )
      ],
    );
  }
}
