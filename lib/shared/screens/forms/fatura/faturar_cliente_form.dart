import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/myself_model.dart';
import 'package:caveo/shared/screens/forms/fatura/faturar_servicos_form.dart';
import 'package:caveo/shared/screens/forms/shared/cliente_form_select.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FaturaClienteForm extends StatefulWidget {
  FaturaClienteForm({Key key, this.fatura, this.tipoPessoa}) : super(key: key);
  final Fatura fatura;
  final String tipoPessoa;

  @override
  FaturaClienteFormState createState() => FaturaClienteFormState();
}

class FaturaClienteFormState extends State<FaturaClienteForm> {
  @override
  Widget build(BuildContext context) {
    return new ClienteFormSelect(
      pageTitle: "Faturar",
      tipoPessoa: widget.tipoPessoa,
      onSelected: (Cliente cliente) async =>
          onClienteSelected(context, cliente),
    );
  }

  void onClienteSelected(BuildContext context, Cliente cliente) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    Myself myself = await authService.myself();
    
    Fatura fatura = widget.fatura ?? new Fatura();
    fatura.empresa = myself.empresa;
    fatura.cliente = cliente;
    fatura.efetiva = true;
    fatura.status = 'NAO_FATURADO';

    DateTime datetime = await _showDatePicker(context);

    if (datetime != null) {
      fatura.dataEmissao = datetime.toIso8601String();
      _confirmCliente(fatura);
    }
  }

  _confirmCliente(Fatura fatura) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FaturarServicosForm(fatura: fatura)));
  }

  Future<DateTime> _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      helpText: ("Confirme a data"),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000, 1),
      lastDate: DateTime.now(),
    );
    return datetime;
  }
}
