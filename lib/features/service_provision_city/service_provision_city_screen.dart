import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../design-system/tokens.dart';
import '../../design-system/ui/button.dart';
import '../../support/components/scrollable_scaffold.dart';
import '../../support/utils/app_routes.dart';
import '../invoice/ui/viewmodel/invoice_form_viewmodel.dart';
import 'widgets/location_checkbox_widget.dart';

class ServiceProvisionCityScreen extends StatefulWidget {
  const ServiceProvisionCityScreen({super.key});

  @override
  State<ServiceProvisionCityScreen> createState() =>
      _ServiceProvisionCityScreenState();
}

class _ServiceProvisionCityScreenState
    extends State<ServiceProvisionCityScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    final invoiceFormViewModel = context.watch<InvoiceFormViewModel>();

    late final bool isEditing = (ModalRoute.of(context)?.settings.arguments
            as Map<String, dynamic>?)?['isEditing'] ??
        false;

    return ScrollableScaffold(
      iconGoBack: invoiceFormViewModel.formMode == FormMode.edit
          ? Icons.close
          : Icons.arrow_back,
      title: 'Cidade prestadora de serviços',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informe o local que prestou serviço',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Caso o local de prestação de serviço seja diferente do local padrão do hospital/paciente, altere para o local correto',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s500,
            ),
          ),
          SizedBox(height: Tokens.spacing.s16),
          LocationCheckboxWidget(
            icon: Icons.location_on_outlined,
            title: invoiceFormViewModel.invoice.serviceCity.display,
            subtitle: 'Seu local atual',
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.serviceProvisionAddressAllowed,
              );
            },
          ),
        ],
      ),
      floatingActionButton: ButtonWidget(
        text: 'Continuar',
        onPressed: () {
          if (isEditing) {
            Navigator.of(context).pop();
            return;
          }

          Navigator.pushNamed(context, AppRoutes.invoiceValue);
        },
      ),
    );
  }
}
