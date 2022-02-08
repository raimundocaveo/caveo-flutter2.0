import 'package:caveo/shared/models/chart_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class FaturamentoPorMesChart extends StatefulWidget {
  final Widget child;
  final List<ChartData> data;
  

  const FaturamentoPorMesChart({Key key, this.child, @required this.data})
      : super(key: key);

  @override
  _FaturamentoPorMesChartState createState() => _FaturamentoPorMesChartState();
}

class _FaturamentoPorMesChartState extends State<FaturamentoPorMesChart> {
  int touchedIndex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: _buildChart(),
    ));
  }

  Widget _buildChart() {
    return AspectRatio(
      aspectRatio: 0.9,
      child: BarChart(
        mainBarData(),
      ),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    bool isTouched = false,
    Color barColor = Colors.grey,
    double width = 16,
    List<int> showTooltips = const [],
  }) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
            y: isTouched ? y + 1 : y,
            colors: isTouched ? [barColor] : [barColor.withAlpha(50)],
            width: width),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups() {
    int index = 0;
    return widget.data.map<BarChartGroupData>((e) {
      return makeGroupData(index++, e.value, isTouched: false, barColor: e.color);
    }).toList();
  }

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
            tooltipBgColor: Colors.grey[100],
            tooltipRoundedRadius: 50,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              ChartData data = widget.data.elementAt(group.x.toInt());
              return BarTooltipItem(data.title + '\n' + data.valueCurrency, TextStyle(color: Colors.black));
            }),
        touchCallback: (barTouchResponse) {
          setState(() {
            if (barTouchResponse.spot != null &&
                barTouchResponse.touchInput is! FlPanEnd &&
                barTouchResponse.touchInput is! FlLongPressEnd) {
              touchedIndex = barTouchResponse.spot.touchedBarGroupIndex;
            } else {
              touchedIndex = -1;
            }
          });
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: SideTitles(
          showTitles: false,
        ),
        leftTitles: SideTitles(
          showTitles: false,
        ),
      ),
      borderData: FlBorderData(
        show: false,
      ),
      barGroups: showingGroups(),
    );
  }
}
