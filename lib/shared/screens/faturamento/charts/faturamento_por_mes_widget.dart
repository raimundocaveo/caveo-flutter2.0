import 'package:caveo/shared/screens/faturamento/charts/faturamento_por_mes_chart.dart';
import 'package:caveo/shared/utils/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FaturamentoPorMesWidget extends StatefulWidget {
  @override
  _FaturamentoPorMesWidgetState createState() =>
      _FaturamentoPorMesWidgetState();
}

class _FaturamentoPorMesWidgetState extends State<FaturamentoPorMesWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildInformations(context),
        FaturamentoPorMesChart(child: _buildInformations(context),),
      ],
    );
  }

  Widget _buildInformations(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              HideableText(
                "R\$ 200.0001",
                style: Theme.of(context)
                    .textTheme
                    .headline4
                    .copyWith(color: Colors.black),
              )
            ],
          ),
          Row(
            children: [
              Text(
                "Faturados",
                style: Theme.of(context).textTheme.caption,
              )
            ],
          ),
        ],
      ),
    );
  }
}
