import 'package:caveo/shared/components/indicator.dart';
import 'package:caveo/shared/models/chart_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
class FaturamentoGeralChart extends StatelessWidget {
  final Widget child;
  final bool showIndicator;
  final List<ChartData> data;

  const FaturamentoGeralChart({Key key, @required this.data, this.child, this.showIndicator = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    

    return Column(
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [_buildChart(), child],
          ),
        ),
        showIndicator
            ? Padding(
                padding: EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _buildIndicator(),
                ),
              )
            : Container()
      ],
    );
  }

  Widget _buildChart() {
    return AspectRatio(
        aspectRatio: 1.3,
        child: PieChart(
          PieChartData(
              borderData: FlBorderData(
                show: false,
              ),
              sectionsSpace: 4,
              sections: showingSections()),
        ));
  }

  List<Widget> _buildIndicator() {
    return data.map<Widget>((element) {
      return Indicator(
        color: element.color,
        text: element.title,
        isSquare: false,
        size: 16,
        textColor: Colors.grey,
      );
    }).toList();
  }

  List<PieChartSectionData> showingSections() {
    final double fontSize = 16;
    final double radius = 16;
    return data.map<PieChartSectionData>((element) {
      return PieChartSectionData(
            showTitle: false,
            color: element.color,
            value: element.value,
            title: element.title,
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
    }).toList();
  }
}
