import 'package:flutter/material.dart';

import '../../features/services/di/service_factory.dart';
import '../../support/styles/application_colors.dart';
import '../../support/utils/event_trigger.dart';
import '../icons/caveo_icons_icons.dart';
import '../models/myself_model.dart';
import '../models/servico_model.dart';
import '../models/tipo_model.dart';
import '../screens/forms/empresa/empresa_form.dart';
import '../screens/forms/servico/plantao/calendar_view.dart';
import '../utils/check_function.dart';
import 'main_actions.dart';

class FloatingButtonCaveo extends StatelessWidget {
  final double cadastralStatus;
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
      onPressed: () => _showActionsBottomSheet(context),
      child: const Icon(
        CaveoIcons.logo,
        color: ApplicationColors.greenMainButton02,
      ),
    );
  }

  void _showActionsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: ApplicationColors.transparent,
      elevation: 32,
      builder: (BuildContext bc) {
        return MainActions(
          itens: [
            ActionMenu(
              label: 'Calendário',
              icon: Icons.calendar_today_outlined,
              callback: () => _handleCalendarAction(bc),
            ),
            ActionMenu(
              label: 'Registrar serviço',
              icon: CaveoIcons.clientes,
              callback: () => _handleRegisterServiceAction(bc),
            ),
            ActionMenu(
              label: 'Emitir nota fiscal',
              icon: CaveoIcons.money,
              callback: () => _handleInvoiceAction(bc),
            ),
          ],
        );
      },
    );
  }

  Future<void> _handleCalendarAction(BuildContext context) async {
    if (!context.mounted) return;
    
    await EventTrigger.triggerEvent(event: Event.visualizouCalendario);
    
    if (!context.mounted) return;
    final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
    
    if (!context.mounted) return;
    if (checkHasEmpresaSet) {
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
        context, 
        MaterialPageRoute(builder: (context) => const CompanyForm()),
      );
    }
  }

  Future<void> _handleRegisterServiceAction(BuildContext context) async {
    if (!context.mounted) return;
    
    final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
    
    if (!context.mounted) return;
    if (checkHasEmpresaSet) {
      await Navigator.pushNamed(context, ServiceFactory.serviceTypeRoute);
    } else {
      await Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => const CompanyForm()),
      );
    }
  }

  Future<void> _handleInvoiceAction(BuildContext context) async {
    if (!context.mounted) return;
    
    final hasCompanySet = await CheckFunctions.checkHasCompany(context);
    const companyIsReady = 6;

    if (!context.mounted) return;
    
    if (!hasCompanySet) {
      await Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => const CompanyForm()),
      );
      return;
    }
    
    if (cadastralStatus == companyIsReady || 
        businessProfile == BusinessProfile.accountingExchange) {
      if (!context.mounted) return;
      await Navigator.pushNamed(context, '/invoice_list');
      return;
    }

    showDialog();
  }
}
