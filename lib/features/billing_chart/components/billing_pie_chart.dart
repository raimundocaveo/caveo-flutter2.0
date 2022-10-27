import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BillingPieChart extends StatelessWidget {
  final List<PieChartSectionData>? sections;
  final Function(int touchedIndex) onTap;

  const BillingPieChart({super.key, this.sections, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: AspectRatio(
        aspectRatio: 1,
        child: PieChart(
          PieChartData(
            pieTouchData: PieTouchData(
              touchCallback: (__, response) {
                var touchedIndex = 0;
                if (response?.touchedSection == null) {
                  touchedIndex = 0;
                  return;
                }
                touchedIndex = response!.touchedSection!.touchedSectionIndex;
                if (touchedIndex >= 0) {
                  onTap(touchedIndex);
                }
              },
            ),
            sectionsSpace: 8,
            sections: sections,
          ),
        ),
      ),
    );
  }
}
