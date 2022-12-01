import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/billing_chart/billing_chart_factory.dart';
import '../../../features/onboarding/onboarding.dart';
import '../../../features/taxes/month_taxes/month_taxes_view_controller.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/components/gradient_text_button.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/subscription_manage.dart';
import '../../components/bottom_appbar_caveo.dart';
import '../../components/floating_button_caveo.dart';
import '../../components/page_indicator.dart';
import '../../components/user_profile_widget.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/myself_model.dart';
import '../../services/auth_service.dart';
import '../../services/notification/cloud_messaging_service.dart';
import '../../services/notification/notification_service.dart';
import '../../services/storage_service.dart';
import '../../utils/check_function.dart';
import '../faturas/fatura_main.dart';
import '../forms/empresa/empresa_form.dart';
import '../menu/profile_page.dart';
import '../servicos/servicos_main.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  MainViewState createState() => MainViewState();
}

class MainViewState extends State<MainView> with TickerProviderStateMixin {
  PageController controller = PageController();
  late StatefulWidget billingChartWidget;
  late StatefulWidget barChartWidget;

  late Future<Myself> data;
  int currentIndex = 0;

  @override
  void initState() {
    _initializeFirebaseMessaging();
    data = Provider.of<AuthService>(context, listen: false).myself(force: true);
    billingChartWidget = BillingChartFactory.billingChart();
    barChartWidget = BillingChartFactory.barChart();
    _checkNotifications();
    _verifyIfIsFirstAccess();
    super.initState();
  }

  Future<void> _verifyIfIsFirstAccess() async {
    final storage = context.read<StorageService>();
    final hasCompany = await CheckFunctions.checkHasCompany(context);

    await storage.getValue(key: 'document_collected').then((value) {
      final hasCollected = value ?? false;

      if (hasCollected || !hasCompany) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Onboarding()));
      }
    });
  }

  void _initializeFirebaseMessaging() {
    Provider.of<CloudMessagingService>(context, listen: false).initialize(context);
  }

  void _checkNotifications() {
    Provider.of<NotificationService>(context, listen: false).checkForNotifications();
  }

  Widget buildIndicatorRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        PageIndicator(
          positionIndex: 0,
          currentIndex: currentIndex,
        ),
        const SizedBox(
          width: 8.0,
        ),
        PageIndicator(
          positionIndex: 1,
          currentIndex: currentIndex,
        ),
      ],
    );
  }

  Widget _buildPaginator() {
    return buildIndicatorRow();
  }

  void onChangedFunction(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColors.backgroundAppBarDefault,
      floatingActionButton: const FloatingButtonCaveo(),
      bottomNavigationBar: const BottomAppBarCaveo(setMain: true),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Stack(
        children: [
          Container(color: ApplicationColors.backgroundColor, height: double.infinity),
          Container(
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16.0), bottomRight: Radius.circular(16.0)),
              gradient: LinearGradient(
                end: Alignment.topRight,
                begin: Alignment.bottomLeft,
                colors: [ApplicationColors.baseBlue01, ApplicationColors.baseBlue02],
              ),
            ),
          ),
          DefaultScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  InkWell(
                    child: UserProfileWidget(expanded: false, data: data),
                    onTap: () {
                      SubscriptionManage.stepPage(context);
                      Navigator.pushNamed(context, ProfilePage.route, arguments: data);
                      CheckFunctions.logoutUserIfNotAuthenticated(context);
                    },
                  ),
                  const SizedBox(height: 20.0),
                  Expanded(
                    child: Card(
                      clipBehavior: Clip.hardEdge,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: PageView(
                        controller: controller,
                        onPageChanged: onChangedFunction,
                        children: [
                          billingChartWidget,
                          barChartWidget,
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  _buildPaginator(),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GradientTextButton(
                        icon: CaveoIcons.servicos,
                        description: 'Serviços',
                        onPressed: () async {
                          SubscriptionManage.stepPage(context);
                          final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
                          if (checkHasCompanySet) {
                            await Navigator.push(context, MaterialPageRoute(builder: (_) => const ServicosMain()));
                          } else {
                            await Navigator.push(context, MaterialPageRoute(builder: (_) => const EmpresaForm()));
                          }
                        },
                      ),
                      const SizedBox(width: 16),
                      GradientTextButton(
                          icon: CaveoIcons.faturar,
                          description: 'Notas Fiscais',
                          onPressed: () async {
                            SubscriptionManage.stepPage(context);
                            final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
                            if (checkHasCompanySet) {
                              await Navigator.push(
                                  context, MaterialPageRoute(builder: (context) => const FaturaMain()));
                            } else {
                              await Navigator.push(
                                  context, MaterialPageRoute(builder: (context) => const EmpresaForm()));
                            }
                          }),
                      const SizedBox(width: 16),
                      GradientTextButton(
                        icon: CaveoIcons.tributos,
                        description: 'Impostos',
                        taxesCount: true,
                        onPressed: () async {
                          SubscriptionManage.stepPage(context);
                          final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);

                          if (checkHasCompanySet) {
                            await Navigator.pushNamed(context, MonthTaxesViewController.route);
                          } else {
                            await Navigator.push(context, MaterialPageRoute(builder: (context) => const EmpresaForm()));
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
