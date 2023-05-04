import 'package:flutter/material.dart';

import '../../features/monthly_report/monthly_report_factory.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../../support/utils/event_trigger.dart';
import '../../support/utils/subscription_manage.dart';
import '../icons/caveo_icons_icons.dart';
import '../screens/forms/empresa/empresa_form.dart';
import '../utils/check_function.dart';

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
                        child: Text(
                          'Início',
                          textAlign: TextAlign.center,
                          style: AppFonts.golosTextRegular(13, AppColors.blueGrey),
                        ))
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Text(
                'Atalho',
                textAlign: TextAlign.center,
                style: AppFonts.golosTextRegular(13, AppColors.blueGrey),
              ),
            ),
            MaterialButton(
              onPressed: () async {
                await EventTrigger.triggerEvent(event: Event.visualizou_balanco_mensal);
                SubscriptionManage.stepPage(context);
                final checkHasCompany = await CheckFunctions.checkHasCompany(context);

                if (checkHasCompany) {
                  await Navigator.pushNamed(context, MonthlyReportFactory.monthlyReportRoute);
                } else {
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => const CompanyForm()));
                }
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
                      child: Text(
                        'Relatórios',
                        style: AppFonts.golosTextRegular(13, AppColors.blueGrey),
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
}
