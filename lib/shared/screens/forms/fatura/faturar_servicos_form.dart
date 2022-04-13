import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/fatura_model.dart';
import '../../../models/servico_model.dart';
import '../../../repositories/query_parameters.dart';
import '../shared/servico_form_select.dart';
import 'fatura_resumo_header.dart';
import 'fatura_valor_form.dart';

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
  Map<String, dynamic> filterParams = {};
  @override
  void initState() {
    filterParams['cliente'] = widget.fatura.cliente.id;
    filterParams['status_fatura'] = 'NAO_FATURADO';

    if (widget.startDate != null) {
      filterParams['data_after'] = _formatDateParam(widget.startDate);
    }

    if (widget.startDate != null) {
      filterParams['data_before'] = _formatDateParam(widget.endDate);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ServicoFormSelect(
      pageTitle: 'Faturar',
      child: _buildHeader(context),
      queryParams: QueryParameters(params: filterParams),
      onSubmit: (servicos) => nextStep(context, servicos),
    );
  }

  Widget _buildDateRangeText(BuildContext context) {
    if (widget.startDate != null && widget.endDate != null) {
      final startDate = _formatDateLabel(widget.startDate);
      final endDate = _formatDateLabel(widget.endDate);
      final textStyle = Theme.of(context).textTheme.caption;

      return Text(
        '$startDate - $endDate',
        style: textStyle.copyWith(fontSize: 14),
      );
    }

    return Container();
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
