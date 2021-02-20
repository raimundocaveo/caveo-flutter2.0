import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_description_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_plantao_form.dart';
import 'package:caveo/shared/screens/forms/shared/cliente_form_select.dart';
import 'package:flutter/material.dart';

class ServicoClienteForm extends StatefulWidget {
  ServicoClienteForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

  @override
  ServicoClienteFormState createState() => ServicoClienteFormState();
}

class ServicoClienteFormState extends State<ServicoClienteForm> {
  @override
  Widget build(BuildContext context) {
    return new ClienteFormSelect(
      pageTitle: "Serviços",
      tipoPessoa: widget.servico.tipo.tipoPessoa,
      onSelected: onClienteSelected,
    );
  }

  void onClienteSelected(Cliente cliente) {
    Servico tempServico = widget.servico;
    tempServico.cliente = cliente;
    _confirmCliente(tempServico);
  }

  _confirmCliente(Servico servico) {
    if (servico.tipo.descricao == "Plantão") {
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
