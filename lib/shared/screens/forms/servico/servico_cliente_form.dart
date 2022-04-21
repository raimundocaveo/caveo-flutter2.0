import 'package:flutter/material.dart';

import '../../../models/cliente_model.dart';
import '../../../models/servico_model.dart';
import '../shared/cliente_form_select.dart';
import 'servico_description_form.dart';
import 'servico_plantao_form.dart';

class ServicoClienteForm extends StatefulWidget {
  const ServicoClienteForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

  @override
  ServicoClienteFormState createState() => ServicoClienteFormState();
}

class ServicoClienteFormState extends State<ServicoClienteForm> {
  @override
  Widget build(BuildContext context) {
    return  ClienteFormSelect(
      pageTitle: 'Serviços',
      tipoPessoa: widget.servico.tipo.tipoPessoa ?? 'TODAS',
      onSelected: onClienteSelected,
    );
  }

  void onClienteSelected(Cliente cliente) {
    Servico tempServico = widget.servico;
    tempServico.cliente = cliente;
    _confirmCliente(tempServico);
  }

  _confirmCliente(Servico servico) {
    if (servico.tipo.descricao == 'Plantão') {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ServicoPlantaoForm(servico: servico)));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ServicoDescriptionForm(servico: servico)));
    }
  }
}
