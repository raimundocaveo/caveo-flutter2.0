import 'package:flutter/material.dart';

import '../../../../features/client_flow/client_flow_factory.dart';
import '../../../../support/enums/nav_client_flow.dart';
import '../../../models/cliente_model.dart';
import '../../../models/servico_model.dart';
import 'servico_description_form.dart';
import 'servico_plantao_form.dart';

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

  void onClienteSelected(Cliente cliente) {
    final tempServico = widget.servico;
    tempServico!.cliente = cliente;
    _confirmCliente(tempServico);
  }

  void _confirmCliente(Servico servico) {
    if (servico.tipo!.description == 'Plantão') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoPlantaoForm(servico: servico)));
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoDescriptionForm(servico: servico)));
    }
  }
}
