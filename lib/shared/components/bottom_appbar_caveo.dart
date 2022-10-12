import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/billing/billing_month/billing_month_view_controller.dart';
import '../../support/styles/application_colors.dart';
import '../../support/styles/application_typography.dart';
import '../../support/utils/event_trigger.dart';
import '../../support/utils/subscription_manage.dart';
import '../icons/caveo_icons_icons.dart';
import '../services/auth_service.dart';

class BottomAppBarCaveo extends StatelessWidget {
  final bool setMain;

  const BottomAppBarCaveo({super.key, required this.setMain});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 0,
      color: ApplicationColors.backgroundAppBarDefault,
      child: SizedBox(
        height: 72.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            MaterialButton(
              onPressed: () {
                if (!setMain) {
                  Navigator.pop(context);
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(
                      CaveoIcons.home,
                      color: Color(0xff78839C),
                    ),
                    Container(
                        padding: const EdgeInsets.only(top: 8.0),
                        width: 64.0,
                        child: const Text(
                          'Início',
                          textAlign: TextAlign.center,
                          style: ApplicationTypography.labelBottomBar,
                        ))
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 12.0),
              child: Text(
                'Cadastrar',
                textAlign: TextAlign.center,
                style: ApplicationTypography.labelBottomBar,
              ),
            ),
            MaterialButton(
              onPressed: () async {
                await EventTrigger.triggerEvent(event: Event.visualizou_balanco_mensal);
                SubscriptionManage.stepPage(context);
                final authService = Provider.of<AuthService>(context, listen: false);
                final mySelf = await authService.myself();

                await Navigator.pushNamed(
                  context,
                  BillingMonthViewController.route,
                  arguments: mySelf.balanceOfTheMonthPdf,
                );
              },
              disabledTextColor: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(CaveoIcons.charts, color: Color(0xff78839C)),
                    Container(
                      padding: const EdgeInsets.only(top: 8.0),
                      width: 64.0,
                      child: const Text(
                        'Relatórios',
                        style: ApplicationTypography.labelBottomBar,
                        textAlign: TextAlign.center,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showToast(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      const SnackBar(
        content: Text(
          'Esta funcionalidade está sendo desenvolvida.',
          style: ApplicationTypography.subtitleLight,
          textAlign: TextAlign.center,
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color(0xef474a51),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
