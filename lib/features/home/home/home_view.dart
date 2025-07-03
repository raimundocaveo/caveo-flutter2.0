import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/session_manager.dart';
import '../../billing_chart/bar_chart/bar_chart_view.dart';
import '../../billing_chart/billing_chart/billing_chart_view.dart';
import 'domain/home_alerts.dart';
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
  String get accountBalance;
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
  ListHomeAlerts get sortedHomeAlerts;

  void didTapMenu();
  void refreshHome();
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
  Future<void> didTapDiscoverMore(String link);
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
          backgroundColor: Tokens.colors.neutral.s50,
          appBar: AppBar(
            foregroundColor: Tokens.colors.darkBackground.s500,
            surfaceTintColor: Tokens.colors.darkBackground.s500,
            backgroundColor: Tokens.colors.darkBackground.s500,
            automaticallyImplyLeading: false,
            elevation: 0,
            toolbarHeight: 0,
          ),
          body: RefreshIndicator(
            backgroundColor: Tokens.colors.darkBackground.s500,
            color: Tokens.colors.neutral.s50,
            onRefresh: () async => viewModel.refreshHome(),
            child: LayoutBuilder(
              builder: (_, constraints) {
                if (viewModel.isLoading) {
                  return Container(
                    color: Tokens.colors.darkBackground.s500,
                    child: const LoadingPlaceholder(),
                  );
                }

                return Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: Container(
                        color: Tokens.colors.darkBackground.s500,
                      ),
                    ),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          ButtonWidget(
                            text: 'Deletar token',
                            onPressed: () async {
                              final beforeToken = await SessionManager
                                  .instance.secureStorage
                                  .read(key: 'token');
                              debugPrint(
                                  'Token antes de deletar: $beforeToken');

                              final beforeRefreshToken = await SessionManager
                                  .instance.secureStorage
                                  .read(key: 'refreshToken');
                              debugPrint(
                                  'refresh token antes de deletar: $beforeRefreshToken');

                              await SessionManager.instance.secureStorage
                                  .delete(key: 'token');
                              final token = await SessionManager
                                  .instance.secureStorage
                                  .read(key: 'token');
                              debugPrint('Token deletado: $token');

                              final refreshToken = await SessionManager
                                  .instance.secureStorage
                                  .read(key: 'refreshToken');
                              debugPrint(
                                  'refresh token deletado: $refreshToken');
                            },
                          ),
                          HomeHeaderWidget(viewModel: viewModel),
                          HomeMainContent(vm: viewModel),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
