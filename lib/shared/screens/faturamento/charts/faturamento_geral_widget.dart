import 'package:caveo/shared/utils/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'faturamento_geral_chart.dart';

class FaturamentoGeralWidget extends StatefulWidget {
  @override
  _FaturamentoGeralWidgetState createState() => _FaturamentoGeralWidgetState();
}

class _FaturamentoGeralWidgetState extends State<FaturamentoGeralWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Expanded(
        child: FaturamentoGeralChart(
          child: _buildInformations(context),
        ),
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(image: AssetImage("assets/credit-card.png")),
          SizedBox(
            height: 8,
          ),
          HideableText(
            "R\$ 200.000",
            style: Theme.of(context)
                .textTheme
                .headline5
                .copyWith(color: Colors.black),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            "faturados",
            style: Theme.of(context).textTheme.caption,
          ),
        ],
      ),
    );
  }
}
