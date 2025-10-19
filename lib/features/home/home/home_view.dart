import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/services/rum/rum_metrics_service.dart';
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
  late final DateTime _screenStartTime;
  late final Stopwatch _screenStopwatch;

  @override
  void initState() {
    super.initState();
    _screenStartTime = DateTime.now();
    _screenStopwatch = Stopwatch()..start();

    // Track screen performance
    RUMMetricsService.trackScreenPerformance(
      screenName: 'home_screen',
      loadTime: Duration.zero, // Will be updated in build
      renderTime: Duration.zero, // Will be updated in build
    );
  }

  @override
  void dispose() {
    // Track user journey when leaving screen
    final timeOnScreen = _screenStopwatch.elapsed;
    RUMMetricsService.trackUserJourney(
      journeyStep: 'home_screen_completed',
      screen: 'home_screen',
      timeOnScreen: timeOnScreen,
      additionalData: {
        'screen_duration_ms': timeOnScreen.inMilliseconds,
        'screen_exit_time': DateTime.now().toIso8601String(),
        'is_loading': widget.viewModel.isLoading,
        'has_banking_account': widget.viewModel.userHasBankingAccount,
        'has_active_banking_account':
            widget.viewModel.userHasActiveBankingAccount,
        'total_notifications': widget.viewModel.totalNotificationsUnread,
        'total_pending_taxes': widget.viewModel.totalPendingTaxes,
        'total_issued_invoices': widget.viewModel.totalIssuedInvoices,
      },
    );

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Track screen render performance
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderTime = _screenStopwatch.elapsed;
      RUMMetricsService.trackScreenPerformance(
        screenName: 'home_screen',
        loadTime: DateTime.now().difference(_screenStartTime),
        renderTime: renderTime,
        additionalData: {
          'widget_count': 1, // Basic widget count
          'is_loading': widget.viewModel.isLoading,
          'has_banking_account': widget.viewModel.userHasBankingAccount,
          'has_active_banking_account':
              widget.viewModel.userHasActiveBankingAccount,
          'total_notifications': widget.viewModel.totalNotificationsUnread,
          'total_pending_taxes': widget.viewModel.totalPendingTaxes,
          'total_issued_invoices': widget.viewModel.totalIssuedInvoices,
          'business_profile': widget.viewModel.businessProfile.toString(),
          'cadastral_status': widget.viewModel.cadastralStatus,
        },
      );
    });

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
              // Track refresh action
              RUMMetricsService.trackFeatureUsage(
                feature: 'home_refresh',
                action: 'pull_to_refresh',
                additionalData: {
                  'screen': 'home_screen',
                  'time_on_screen_ms': _screenStopwatch.elapsed.inMilliseconds,
                  'is_loading': widget.viewModel.isLoading,
                },
              );

              widget.viewModel.refreshHome();
            },
            child: LayoutBuilder(
              builder: (_, constraints) {
                if (widget.viewModel.isLoading) {
                  // Track loading state
                  RUMMetricsService.trackFeatureUsage(
                    feature: 'home_loading',
                    action: 'showing_loading',
                    additionalData: {
                      'screen': 'home_screen',
                      'time_on_screen_ms':
                          _screenStopwatch.elapsed.inMilliseconds,
                    },
                  );

                  return Container(
                    color: Tokens.colors.darkBackground.s500,
                    child: const LoadingPlaceholder(),
                  );
                }

                // Track content loaded state
                RUMMetricsService.trackFeatureUsage(
                  feature: 'home_content',
                  action: 'content_loaded',
                  additionalData: {
                    'screen': 'home_screen',
                    'time_on_screen_ms':
                        _screenStopwatch.elapsed.inMilliseconds,
                    'has_banking_account':
                        widget.viewModel.userHasBankingAccount,
                    'has_active_banking_account':
                        widget.viewModel.userHasActiveBankingAccount,
                    'total_notifications':
                        widget.viewModel.totalNotificationsUnread,
                    'total_pending_taxes': widget.viewModel.totalPendingTaxes,
                    'total_issued_invoices':
                        widget.viewModel.totalIssuedInvoices,
                  },
                );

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
