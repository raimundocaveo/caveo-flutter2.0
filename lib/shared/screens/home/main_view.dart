import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_uxcam/flutter_uxcam.dart';
import 'package:provider/provider.dart';

import '../../../features/billing_chart/billing_chart_factory.dart';
import '../../../features/extract/extract_factory.dart';
import '../../../features/invoice/invoice_factory.dart';
import '../../../features/menu/menu_factory.dart';
import '../../../features/month_closure/month_closure_factory.dart';
import '../../../features/onboarding/onboarding_factory.dart';
import '../../../features/taxes/month_taxes/month_taxes_view_controller.dart';
import '../../../support/components/gradient_text_button.dart';
import '../../../support/components/helper_button.dart';
import '../../../support/components/privacy_policy.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/push_notification.dart';
import '../../../support/utils/subscription_manage.dart';
import '../../components/bottom_appbar_caveo.dart';
import '../../components/floating_button_caveo.dart';
import '../../components/page_indicator.dart';
import '../../components/user_profile_widget.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/myself_model.dart';
import '../../services/auth_service.dart';
import '../../services/storage_service.dart';
import '../../utils/check_function.dart';
import '../forms/empresa/empresa_form.dart';
import '../servicos/servicos_main.dart';

class MainView extends StatefulWidget {
  static const String route = '/home';
  const MainView({super.key});

  @override
  MainViewState createState() => MainViewState();
}

class MainViewState extends State<MainView> with TickerProviderStateMixin {
  late Future<Myself> data;
  late StatefulWidget barChartWidget;
  late StatefulWidget billingChartWidget;

  final controller = PageController();
  final _l10n = Localize.instance.l10n;

  bool _hasDocuments = false;
  int _currentIndex = 0;
  bool _hasDigitalBank = false;

  @override
  void initState() {
    _initializeFirebaseMessaging();
    EventTrigger.triggerEvent(event: Event.inicio);
    data = Provider.of<AuthService>(context, listen: false).myself(force: true);
    billingChartWidget = BillingChartFactory.billingChart();
    barChartWidget = BillingChartFactory.barChart();
    _verifyDocument(data);
    _verifyDigitalBank(data);
    _verifyTermsOfUse(data);
    _initUXCam();
    super.initState();
  }

  Widget get _documentButtonWidget {
    if (!_hasDocuments) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: HelperButton(
        label: _l10n.completeRegistrationMessage,
        onTap: _goToOnboarding,
      ),
    );
  }

  Widget get _monthClosureButtonWidget {
    if (!_hasDigitalBank) return Container();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: HelperButton(
        icon: CaveoIcons.faturar,
        label: _l10n.monthClosureLabel,
        onTap: () {
          data.then(
            (value) {
              Navigator.of(context).pushNamed(
                MonthClosureFactory.route,
                arguments: value.enterprises?[0].id,
              );
            },
          );
        },
      ),
    );
  }

  Widget get _extractButtonWidget {
    final l10n = Localize.instance.l10n;

    if (!_hasDigitalBank) return Container();

    return Row(
      children: [
        GradientTextButton(
          iconPath: Constants.icOutlinedSheetPath,
          description: l10n.extractsTitle,
          onPressed: () async {
            SubscriptionManage.stepPage(context);
            final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
            if (checkHasCompanySet) {
              await Navigator.pushNamed(context, ExtractFactory.route);
            } else {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const CompanyForm()));
            }
          },
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget get _indicatorChartWidget {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        PageIndicator(
          positionIndex: 0,
          currentIndex: _currentIndex,
        ),
        const SizedBox(
          width: 8.0,
        ),
        PageIndicator(
          positionIndex: 1,
          currentIndex: _currentIndex,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: InkWell(
                  child: UserProfileWidget(expanded: false, data: data),
                  onTap: () {
                    SubscriptionManage.stepPage(context);
                    Navigator.pushNamed(context, MenuFactory.menuRoute);
                    CheckFunctions.logoutUserIfNotAuthenticated(context);
                  },
                ),
              ),
              const SizedBox(height: 20),
              _documentButtonWidget,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Card(
                    clipBehavior: Clip.hardEdge,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: PageView(
                      controller: controller,
                      onPageChanged: _onChangedFunction,
                      children: [
                        billingChartWidget,
                        barChartWidget,
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              _indicatorChartWidget,
              const SizedBox(height: 16),
              _monthClosureButtonWidget,
              SingleChildScrollView(
                padding: const EdgeInsets.only(left: 28),
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _extractButtonWidget,
                    GradientTextButton(
                      icon: CaveoIcons.servicos,
                      description: 'Serviços',
                      onPressed: () async {
                        SubscriptionManage.stepPage(context);
                        final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
                        if (checkHasCompanySet) {
                          await Navigator.push(context, MaterialPageRoute(builder: (_) => const ServicosMain()));
                        } else {
                          await Navigator.push(context, MaterialPageRoute(builder: (_) => const CompanyForm()));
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
                            await Navigator.pushNamed(context, InvoiceFactory.invoiceListRoute);
                          } else {
                            await Navigator.push(context, MaterialPageRoute(builder: (context) => const CompanyForm()));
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
                          await Navigator.push(context, MaterialPageRoute(builder: (context) => const CompanyForm()));
                        }
                      },
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _verifyDocument(Future<Myself> user) async {
    await user.then((value) async {
      final enterprise = value.enterprises ?? [];
      if (enterprise.isEmpty) {
        final storage = context.read<StorageService>();

        await storage.getValue(key: 'document_collected').then((value) {
          final hasCollected = value ?? false;

          if (!hasCollected) {
            setState(() {
              _hasDocuments = true;
            });

            _goToOnboarding();
          }
        });
      }
    });
  }

  void _verifyDigitalBank(Future<Myself> user) {
    user.then((userData) {
      if (userData.enterprises?.isNotEmpty ?? false) {
        final hasAccount = userData.enterprises?.first.hasBank ?? false;

        if (hasAccount) {
          setState(() {
            _hasDigitalBank = true;
          });
        }
      }
    });
  }

  Future<void> _initUXCam() async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;

    if (status == TrackingStatus.notDetermined) {
      await AppTrackingTransparency.requestTrackingAuthorization();
    }
    if (status == TrackingStatus.authorized) {
      await FlutterUxcam.optIntoSchematicRecordings();
      await FlutterUxcam.startWithKey(Constants.uxCamKey);
    }
  }

  void _onChangedFunction(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _goToOnboarding() {
    Navigator.pushNamed(context, OnboardingFactory.documentSendRoute);
    data.then((user) {
      Navigator.pushNamed(context, OnboardingFactory.documentSendRoute, arguments: user).then((hasDocumentInbox) {
        if (hasDocumentInbox as bool) {
          setState(() {
            _hasDocuments = false;
          });
        }
      });
    });
  }

  void _initializeFirebaseMessaging() {
    Provider.of<PushNotification>(context, listen: false).init();
    Provider.of<PushNotification>(context, listen: false).saveToken(context);
  }

  void _verifyTermsOfUse(Future<Myself> user) {
    user.then((userData) {
      final accepted = userData.acceptedTermsOfUse ?? false;

      if (!accepted) {
        Future.delayed(const Duration(seconds: 2), () {
          showModalBottomSheet(
              context: context,
              enableDrag: false,
              isDismissible: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              builder: (_) {
                return WillPopScope(
                  onWillPop: () async => false,
                  child: PrivacyPolicy(
                    icon: Icons.verified_user,
                    title: Localize.instance.l10n.termsOfUsePrivacyPolicyTitle,
                  ),
                );
              }).whenComplete(() {
            Provider.of<AuthService>(context, listen: false).saveAcceptedTermsOfUse();
          });
        });
      }
    });
  }
}
