import 'package:flutter/material.dart';

import '../../../../support/styles/application_typography.dart';
import '../../../models/faturamento_analytics_model.dart';
import '../../../utils/text.dart';
import 'faturamento_geral_chart.dart';

class FaturamentoGeralWidget extends StatefulWidget {
  final FaturamentoAnalytics data;

  const FaturamentoGeralWidget({Key key, @required this.data}) : super(key: key);

  @override
  _FaturamentoGeralWidgetState createState() => _FaturamentoGeralWidgetState();
}

class _FaturamentoGeralWidgetState extends State<FaturamentoGeralWidget> {
  @override
  Widget build(BuildContext context) {
    return FaturamentoGeralChart(
      data: widget.data.faturamentoGeralChartData,
      child: _buildInformations(context),
    );
  }

  Widget _buildInformations(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //TODO : Trocar essa imagem
          const Image(image: AssetImage('assets/credit-card.png')),
          const SizedBox(
            height: 8,
          ),
          HideableText(
            widget.data.totalGeralFormatado ?? '',
            style: Theme.of(context).textTheme.headline6.copyWith(color: Colors.black),
          ),
          const SizedBox(
            height: 8,
          ),
          const Text(
            'faturados',
            style: ApplicationTypography.label,
          ),
        ],
      ),
    );
  }
}
