import 'package:flutter/material.dart';

import '../../features/services/di/service_factory.dart';
import '../../support/styles/application_colors.dart';
import '../../support/utils/event_trigger.dart';
import '../../support/utils/subscription_manage.dart';
import '../icons/caveo_icons_icons.dart';
import '../models/myself_model.dart';
import '../models/servico_model.dart';
import '../models/tipo_model.dart';
import '../screens/forms/empresa/empresa_form.dart';
import '../screens/forms/fatura/faturar_form.dart';
import '../screens/forms/servico/plantao/calendar_view.dart';
import '../utils/check_function.dart';
import 'main_actions.dart';

class FloatingButtonCaveo extends StatelessWidget {
  final int cadastralStatus;
  final BusinessProfile businessProfile;
  final VoidCallback showDialog;
  const FloatingButtonCaveo({
    super.key,
    required this.businessProfile,
    required this.cadastralStatus,
    required this.showDialog,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      backgroundColor: ApplicationColors.blueHight.withOpacity(0.95),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: ApplicationColors.transparent,
          elevation: 32,
          builder: (BuildContext bc) {
            CheckFunctions.logoutUserIfNotAuthenticated(context);
            return MainActions(
              itens: [
                ActionMenu(
                  label: 'Calendário',
                  icon: Icons.calendar_today_outlined,
                  callback: () async {
                    await EventTrigger.triggerEvent(event: Event.visualizou_calendario);
                    final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
                    if (checkHasEmpresaSet) {
                      SubscriptionManage.stepPage(context);
                      await Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CalendarView(
                            servico: Servico(
                              tipo: Tipo(description: 'Plantão', id: '3'),
                            ),
                          ),
                        ),
                      );
                    } else {
                      await Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (context) => const CompanyForm()));
                    }
                  },
                ),
                ActionMenu(
                  label: 'Registrar serviço',
                  icon: CaveoIcons.clientes,
                  callback: () async {
                    SubscriptionManage.stepPage(context);
                    final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
                    if (checkHasEmpresaSet) {
                      await Navigator.pushNamed(context, ServiceFactory.serviceTypeRoute);
                    } else {
                      await Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (context) => const CompanyForm()));
                    }
                  },
                ),
                ActionMenu(
                  label: 'Emitir nota fiscal',
                  icon: CaveoIcons.money,
                  callback: () async {
                    SubscriptionManage.stepPage(context);
                    final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
                    const companyIsReady = 8;

                    if (checkHasEmpresaSet == false) {
                      await Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (context) => const CompanyForm()));
                    } else if (cadastralStatus == companyIsReady ||
                        businessProfile == BusinessProfile.accountingExchange) {
                      await Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (context) => const FaturarForm()));
                    } else {
                      showDialog();
                    }
                  },
                )
              ],
            );
          },
        );
      },
      child: const Icon(
        CaveoIcons.logo,
        color: ApplicationColors.greenMainButton02,
      ),
    );
  }
}
