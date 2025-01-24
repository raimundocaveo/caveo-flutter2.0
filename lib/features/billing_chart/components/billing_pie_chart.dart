import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BillingPieChart extends StatelessWidget {
  final List<PieChartSectionData>? sections;

  const BillingPieChart({super.key, this.sections});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.0,
      child: PieChart(
        PieChartData(
          pieTouchData: PieTouchData(),
          sectionsSpace: 8,
          sections: sections,
          centerSpaceRadius: 110
        ),
      ),
    );
  }
}
