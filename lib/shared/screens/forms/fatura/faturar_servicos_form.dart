import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_resumo_header.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_valor_form.dart';
import 'package:caveo/shared/screens/forms/shared/servico_form_select.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FaturarServicosForm extends StatefulWidget {
  final Fatura fatura;
  final DateTime startDate;
  final DateTime endDate;

  const FaturarServicosForm(
      {Key key, this.fatura, this.startDate, this.endDate})
      : super(key: key);

  @override
  _FaturarServicosFormState createState() => _FaturarServicosFormState();
}

class _FaturarServicosFormState extends State<FaturarServicosForm> {
  @override
  Widget build(BuildContext context) {
    return ServicoFormSelect(
      pageTitle: "Faturar",
      child: _buildHeader(context),
      queryParams: QueryParameters(params: {
        "data_after": _formatDateParam(widget.startDate),
        "data_before": _formatDateParam(widget.endDate),
        "cliente" : widget.fatura.cliente.id,
        "is_faturado": false,
      }),
      onSubmit: (servicos) => nextStep(context, servicos),
    );
  }

  Widget _buildDateRangeText(BuildContext context) {
    final startDate = _formatDateLabel(widget.startDate);
    final endDate = _formatDateLabel(widget.endDate);
    final textStyle = Theme.of(context).textTheme.caption;

    return Row(children: [
      Text("$startDate - $endDate", style: textStyle.copyWith(fontSize: 14),)
    ],);
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: FaturaResumoHeader(
        child: _buildDateRangeText(context),
        fatura: widget.fatura,
      ),
    );
  }

  String _formatDateParam(DateTime dateTime) {
    return DateFormat("yyyy-MM-dd").format(dateTime).toString();
  }

  String _formatDateLabel(DateTime dateTime) {
    return DateFormat.yMMMEd("pt-BR").format(dateTime).toString();
  }

  void nextStep(BuildContext context, List<Servico> servicos) {
    Fatura fatura = widget.fatura;
    fatura.servicos = servicos;

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FaturaValorForm(fatura: fatura)));
  }
}
