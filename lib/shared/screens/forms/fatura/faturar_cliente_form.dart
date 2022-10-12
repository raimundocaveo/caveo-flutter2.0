import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/cliente_model.dart';
import '../../../models/fatura_model.dart';
import '../../../services/auth_service.dart';
import '../shared/cliente_form_select.dart';
import 'faturar_servicos_form.dart';

class FaturaClienteForm extends StatefulWidget {
  final Fatura? fatura;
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
    return ClienteFormSelect(
      pageTitle: 'Faturar',
      tipoPessoa: widget.tipoPessoa,
      onSelected: (Cliente cliente) async => onClienteSelected(context, cliente),
    );
  }

  Future<void> onClienteSelected(BuildContext context, Cliente cliente) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final myself = await authService.myself();

    final fatura = widget.fatura ?? Fatura();
    fatura.enterprise = myself.enterprises!.first;
    fatura.client = cliente;
    fatura.efetiva = true;
    fatura.status = 'NAO_FATURADO';
    fatura.issueDate = DateTime.now().toIso8601String();

    _confirmCliente(fatura);
  }

  void _confirmCliente(Fatura fatura) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => FaturarServicosForm(fatura: fatura)));
  }
}
