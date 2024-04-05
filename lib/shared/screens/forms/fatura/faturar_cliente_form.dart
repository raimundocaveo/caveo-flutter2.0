import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../features/client_flow/client_flow_factory.dart';
import '../../../../features/invoice/invoice_factory.dart';
import '../../../../models/client.dart';
import '../../../../models/invoice.dart';
import '../../../../support/enums/invoice_status.dart';
import '../../../../support/enums/nav_client_flow.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/extensions/string_validations.dart';
import '../../../models/myself_model.dart';
import '../../../services/auth_service.dart';

class FaturaClienteForm extends StatefulWidget {
  final Invoice? fatura;
  final String? tipoPessoa;

  const FaturaClienteForm({
    super.key,
    this.fatura,
    this.tipoPessoa,
  });

  @override
  FaturaClienteFormState createState() => FaturaClienteFormState();
}

class FaturaClienteFormState extends State<FaturaClienteForm> {
  @override
  Widget build(BuildContext context) {
    return ClientFlowFactory.selectClient(
      pageTitle: 'Emitir Nota Fiscal',
      navigation: NavClientFlow.clientSelect,
      onSelected: (Client cliente) async => onClienteSelected(context, cliente),
    );
  }

  Future<void> onClienteSelected(BuildContext context, Client cliente) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final myself = await authService.myself();

    final fatura = widget.fatura ?? Invoice();
    fatura.enterprise = myself.enterprises!.first;
    fatura.client = cliente;
    fatura.status = InvoiceStatus.notBilled;
    fatura.issueDate = DateTime.now().toIso8601String();

    if (_clientCityPredicate(fatura)) {
      await Navigator.pushNamed(context, InvoiceFactory.serviceListingRoute, arguments: fatura);
    } else if (_companyCityPredicate(myself) && _clientCompanyNumberPredicate(fatura)) {
      await Navigator.pushNamed(context, InvoiceFactory.serviceListingRoute, arguments: fatura);
    } else if (_userCompanyCityPredicate(myself)) {
      await Navigator.pushNamed(context, InvoiceFactory.serviceListingRoute, arguments: fatura);
    } else {
      await Navigator.pushNamed(context, InvoiceFactory.invoiceAddressRoute, arguments: fatura);
    }
  }

  //TODO : Por hora definimos as regras nesse trecho, futuramente vamos trabalhar com outra forma de criar restrições

  bool _clientCityPredicate(Invoice invoice) {
    return invoice.client?.city?.toLowerCase() == 'londrina';
  }

  bool _clientCompanyNumberPredicate(Invoice invoice) {
    return invoice.client?.documentNumber == '23488224000190';
  }

  bool _companyCityPredicate(Myself myself) {
    final cityName = myself.enterprises?.first.city?.toLowerCase().accentRemoval().removeSpecialCharacters;

    return cityName == 'eusebio';
  }

  bool _userCompanyCityPredicate(Myself myself) {
    final cityName = myself.enterprises?.first.city?.toLowerCase().accentRemoval().removeSpecialCharacters;

    const validCities = ['belohorizonte', 'brasilia', 'dracena', 'ribeiraopreto', 'portoalegre'];

    return validCities.contains(cityName);
  }
}
