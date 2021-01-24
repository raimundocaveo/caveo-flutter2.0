import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/myself_model.dart';
import 'package:caveo/shared/screens/forms/fatura/faturar_servicos_form.dart';
import 'package:caveo/shared/screens/forms/shared/cliente_form_select.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:caveo/shared/utils/date_range_picker.dart' as date_range_picker;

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
    fatura.dataEmissao = DateTime.now().toIso8601String();

    _confirmCliente(fatura);
  }

  _confirmCliente(Fatura fatura) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FaturarServicosForm(fatura: fatura)));
  }
}
