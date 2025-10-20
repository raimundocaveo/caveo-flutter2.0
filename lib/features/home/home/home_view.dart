import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/placeholders/loading_placeholder.dart';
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
  bool isNationalSimpleOptant();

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

class HomeView extends StatefulWidget {
  final HomeViewModelProtocol viewModel;

  const HomeView({required this.viewModel, super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.viewModel,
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
            onRefresh: () async {
              widget.viewModel.refreshHome();
            },
            child: LayoutBuilder(
              builder: (_, constraints) {
                if (widget.viewModel.isLoading) {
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
                          HomeHeaderWidget(viewModel: widget.viewModel),
                          HomeMainContent(vm: widget.viewModel),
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
