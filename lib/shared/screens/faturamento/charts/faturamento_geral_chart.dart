import 'package:caveo/shared/components/indicator.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

const Color faturadoColor = Color(0xff13d38e);
const Color naoFaturadoColor = Color(0xfff8b250);

class FaturamentoGeralChart extends StatelessWidget {
  final Widget child;
  final bool showIndicator;

  const FaturamentoGeralChart({Key key, this.child, this.showIndicator = true})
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
    return List.generate(2, (index) {
      final color = index == 0 ? faturadoColor : naoFaturadoColor;
      final title = index == 0 ? 'Faturado' : 'Não faturados';
      return Indicator(
        color: color,
        text: title,
        isSquare: false,
        size: 16,
        textColor: Colors.grey,
      );
    });
  }

  List<PieChartSectionData> showingSections() {
    return List.generate(2, (i) {
      final double fontSize = 16;
      final double radius = 16;
      switch (i) {
        case 0:
          return PieChartSectionData(
            showTitle: false,
            color: const Color(0xff0293ee),
            value: 40,
            title: '40%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 1:
          return PieChartSectionData(
            showTitle: false,
            color: const Color(0xfff8b250),
            value: 30,
            title: '30%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 2:
          return PieChartSectionData(
            color: const Color(0xff845bef),
            value: 15,
            title: '15%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 3:
          return PieChartSectionData(
            color: const Color(0xff13d38e),
            value: 15,
            title: '15%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        default:
          return null;
      }
    });
  }
}
