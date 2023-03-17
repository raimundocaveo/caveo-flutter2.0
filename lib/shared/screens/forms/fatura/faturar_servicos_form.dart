import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/fatura_model.dart';
import '../../../models/servico_model.dart';
import '../../../repositories/query_parameters.dart';
import '../shared/servico_form_select.dart';
import 'fatura_resumo_header.dart';
import 'fatura_valor_form.dart';

class FaturarServicosForm extends StatefulWidget {
  final Fatura? fatura;
  final DateTime? startDate;
  final DateTime? endDate;

  const FaturarServicosForm({
    super.key,
    this.fatura,
    this.startDate,
    this.endDate,
  });

  @override
  _FaturarServicosFormState createState() => _FaturarServicosFormState();
}

class _FaturarServicosFormState extends State<FaturarServicosForm> {
  Map<String, dynamic> filterParams = {};

  @override
  void initState() {
    final status = ['PREVISTO', 'NAO_FATURADO'];

    filterParams['status'] = status.join('&status=');
    filterParams['clientId'] = widget.fatura!.client!.id;
    filterParams['date'] = _formatDateParam(DateTime.now());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ServicoFormSelect(
      onSelected: (_) {},
      pageTitle: 'Emitir Nota Fiscal',
      queryParams: QueryParameters(params: filterParams),
      onSubmit: (servicos) => nextStep(context, servicos),
      child: _buildHeader(context),
    );
  }

  Widget _buildDateRangeText(BuildContext context) {
    if (widget.startDate != null && widget.endDate != null) {
      final startDate = _formatDateLabel(widget.startDate!);
      final endDate = _formatDateLabel(widget.endDate!);
      final textStyle = Theme.of(context).textTheme.bodySmall;

      return Text(
        '$startDate - $endDate',
        style: textStyle!.copyWith(fontSize: 14),
      );
    }

    return Container();
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: FaturaResumoHeader(
        fatura: widget.fatura!,
        child: _buildDateRangeText(context),
      ),
    );
  }

  String _formatDateParam(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime).toString();
  }

  String _formatDateLabel(DateTime dateTime) {
    return DateFormat.yMMMEd('pt-BR').format(dateTime).toString();
  }

  void nextStep(BuildContext context, List<Servico> servicos) {
    final fatura = widget.fatura;
    fatura!.servicos = servicos;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FaturaValorForm(fatura: fatura),
      ),
    );
  }
}
