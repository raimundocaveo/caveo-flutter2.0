import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class FaturamentoPorMesChart extends StatefulWidget {
  final Widget child;

  const FaturamentoPorMesChart({Key key, this.child}) : super(key: key);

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
      aspectRatio: 1.2,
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

  List<BarChartGroupData> showingGroups() => List.generate(12, (i) {
        Color barColor = Color(0xFF12C869);
        switch (i) {
          case 0:
            return makeGroupData(0, 5,
                isTouched: i == touchedIndex, barColor: barColor);
          case 1:
            return makeGroupData(1, 6.5,
                isTouched: i == touchedIndex, barColor: barColor);
          case 2:
            return makeGroupData(2, 5,
                isTouched: i == touchedIndex, barColor: barColor);
          case 3:
            return makeGroupData(3, 7.5,
                isTouched: i == touchedIndex, barColor: barColor);
          case 4:
            return makeGroupData(4, 9,
                isTouched: i == touchedIndex, barColor: barColor);
          case 5:
            return makeGroupData(5, 11.5,
                isTouched: i == touchedIndex, barColor: barColor);
          case 6:
            return makeGroupData(6, 6.5,
                isTouched: i == touchedIndex, barColor: barColor);
          default:
            return makeGroupData(6, 6.5,
                isTouched: i == touchedIndex, barColor: barColor);;
        }
      });

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
            tooltipBgColor: Colors.grey[100],
            tooltipRoundedRadius: 50,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              String weekDay;
              switch (group.x.toInt()) {
                case 0:
                  weekDay = 'Monday';
                  break;
                case 1:
                  weekDay = 'Tuesday';
                  break;
                case 2:
                  weekDay = 'Wednesday';
                  break;
                case 3:
                  weekDay = 'Thursday';
                  break;
                case 4:
                  weekDay = 'Friday';
                  break;
                case 5:
                  weekDay = 'Saturday';
                  break;
                case 6:
                  weekDay = 'Sunday';
                  break;
              }

              return BarTooltipItem(weekDay + '\n' + (rod.y - 1).toString(),
                  TextStyle(color: Colors.black));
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
