import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BillingPieChart extends StatelessWidget {
  final List<PieChartSectionData>? sections;
  final Function(int touchedIndex) onTap;
  final double padding;

  const BillingPieChart({super.key, this.sections, required this.onTap, required this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: PieChart(
          PieChartData(
            pieTouchData: PieTouchData(
              touchCallback: _touchCallback,
            ),
            sectionsSpace: 8,
            sections: sections,
          ),
        ),
      ),
    );
  }

  void _touchCallback(FlTouchEvent event, PieTouchResponse? response) {
    var touchedIndex = 0;
    if (response?.touchedSection == null) {
      touchedIndex = 0;
      return;
    }
    touchedIndex = response!.touchedSection!.touchedSectionIndex;
    if (touchedIndex >= 0) {
      onTap(touchedIndex);
    }
  }
}
