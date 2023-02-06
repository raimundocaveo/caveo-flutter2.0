import 'package:flutter/material.dart';

import '../../support/styles/application_colors.dart';
import '../../support/utils/event_trigger.dart';
import '../../support/utils/subscription_manage.dart';
import '../icons/caveo_icons_icons.dart';
import '../models/servico_model.dart';
import '../models/tipo_model.dart';
import '../screens/forms/empresa/empresa_form.dart';
import '../screens/forms/fatura/faturar_form.dart';
import '../screens/forms/servico/plantao/calendar_view.dart';
import '../screens/forms/servico/servico_tipo_form.dart';
import '../utils/check_function.dart';
import 'main_actions.dart';

class FloatingButtonCaveo extends StatelessWidget {
  const FloatingButtonCaveo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: FloatingActionButton(
        shape: const CircleBorder(
          side: BorderSide(
            width: 5.0,
            color: ApplicationColors.backgroundAppBarDefault,
          ),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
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
                        await Navigator.pushReplacement(
                            context, MaterialPageRoute(builder: (context) => ServicoTipoForm(servico: Servico())));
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
                      if (checkHasEmpresaSet) {
                        await Navigator.pushReplacement(
                            context, MaterialPageRoute(builder: (context) => const FaturarForm()));
                      } else {
                        await Navigator.pushReplacement(
                            context, MaterialPageRoute(builder: (context) => const CompanyForm()));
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
      ),
    );
  }
}
