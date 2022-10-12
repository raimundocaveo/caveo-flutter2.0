import 'package:flutter/material.dart';

import '../../../models/cliente_model.dart';
import '../../../models/servico_model.dart';
import '../shared/cliente_form_select.dart';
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
    return ClienteFormSelect(
      pageTitle: 'Serviços',
      tipoPessoa: widget.servico!.tipo!.personKind,
      onSelected: onClienteSelected,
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
