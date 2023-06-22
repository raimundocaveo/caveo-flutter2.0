import 'package:flutter/material.dart';

import '../../../../features/client_flow/client_flow_factory.dart';
import '../../../../features/services/di/service_factory.dart';
import '../../../../models/client.dart';
import '../../../../support/enums/nav_client_flow.dart';
import '../../../models/servico_model.dart';
import 'servico_description_form.dart';

class ServicoClienteForm extends StatefulWidget {
  final Servico? servico;

  const ServicoClienteForm({super.key, this.servico});

  @override
  ServicoClienteFormState createState() => ServicoClienteFormState();
}

class ServicoClienteFormState extends State<ServicoClienteForm> {
  @override
  Widget build(BuildContext context) {
    return ClientFlowFactory.selectClient(
      pageTitle: 'Serviços',
      onSelected: onClienteSelected,
      navigation: NavClientFlow.clientSelect,
    );
  }

  void onClienteSelected(Client cliente) {
    final tempServico = widget.servico;
    tempServico!.cliente = cliente;
    _confirmCliente(tempServico);
  }

  void _confirmCliente(Servico servico) {
    if (servico.tipoId == '3') {
      // Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoPlantaoForm(servico: servico)));
      Navigator.pushNamed(context, ServiceFactory.serviceMedicalDutyRoute, arguments: servico);
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoDescriptionForm(servico: servico)));
    }
  }
}
