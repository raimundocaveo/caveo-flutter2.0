import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../api/routes/billing_chart_routes.dart';
import '../../../support/components/legend.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../models/billing_details.dart';
import '../uses_case/bar_chart_use_case.dart';

class BarChartSample2 extends StatefulWidget {
  const BarChartSample2({super.key});

  @override
  State<StatefulWidget> createState() => BarChartSample2State();
}

class BarChartSample2State extends State<BarChartSample2> {
  final Color leftBarColor = ApplicationColors.baseBlue02;
  final Color rightBarColor = ApplicationColors.green;
  final double width = 10;
  final double width2 = 14;
  double totalFaturado = 0.0;
  bool _isLoading = true;

  late List<BarChartGroupData> rawBarGroups;
  final titles = <String>['Jan', 'Fev', 'Mar', 'Mai', 'Abr', 'Jun', 'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'];
  late List<BarChartGroupData> showingBarGroups;

  late List<BarChartGroupData> testGroup = [];

  int touchedGroupIndex = -1;

  double buildPlantaoAmount(List<BillingDetails> listTotalBilling, int month) {
    final value = listTotalBilling.firstWhere((element) => element.month == month);

//print(value.amount);

    return value.amount;
  }

  bool _hasError = false;

  void buildChart() {
    BarChartUseCase(routes: BillingChartRoutes()).execute(
      starDate: '2022-01-01',
      endDate: '2022-11-10',
      success: (listTotalBilling, listDutyBilling) {
        testGroup = listTotalBilling.map(
          (amount) {
            var value = 0.0;

            totalFaturado += amount.amount;

            for (var element in listDutyBilling) {
              if (element.month == amount.month) {
                value = element.amount;
              } else {
                value = 0;
              }
            }

            return makeGroupData(
              amount.month - 1,
              value,
              amount.amount,
            );
          },
        ).toList();

        setState(() {
          _isLoading = false;
          showingBarGroups = testGroup;
        });

        print(testGroup);
      },
      failure: (error) {
        if (mounted) setState(() => _isLoading = false);

        if (mounted) setState(() => _hasError = true);
      },
    );
  }

  @override
  void initState() {
    super.initState();

    final barGroup1 = makeGroupData(0, 1200, 1790.01);
    final barGroup2 = makeGroupData(1, 2344, 2467.77);
    final barGroup3 = makeGroupData(2, 3233.33, 4233.33);
    final barGroup4 = makeGroupData(3, 1565, 1233);
    final barGroup5 = makeGroupData(4, 459, 900);
    final barGroup6 = makeGroupData(5, 783, 934);
    final barGroup7 = makeGroupData(6, 234, 2344);
    final barGroup8 = makeGroupData(1, 784, 2467.77);
    final barGroup9 = makeGroupData(1, 678, 2467.77);
    final barGroup10 = makeGroupData(1, 932, 2467.77);
    final barGroup11 = makeGroupData(1, 923, 2467.77);
    final barGroup12 = makeGroupData(1, 230, 2467.77);

    final items = [
      barGroup1,
      barGroup2,
      barGroup3,
      barGroup4,
      barGroup5,
      barGroup6,
      barGroup7,
      barGroup8,
      barGroup9,
      barGroup10,
      barGroup11,
      barGroup12,
    ];

    rawBarGroups = items;

    showingBarGroups = rawBarGroups;

    buildChart();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const LoadingPlaceholder();

    if (_hasError) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            FontAwesomeIcons.chartSimple,
            size: 90,
            color: Colors.black12,
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            'Tente novamente mais tarde',
            style: ApplicationTypography.poppinsRegularDarkGray(18),
          ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Faturamento total',
                style: ApplicationTypography.segoeRegularLightGray01(16),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            totalFaturado.toMoney(),
            style: ApplicationTypography.segoeSemiBold(26, Colors.black54),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: showingBarGroups.length * 50,
                child: BarChart(
                  BarChartData(
                    maxY: 9000,
                    barTouchData: BarTouchData(
                      touchTooltipData: BarTouchTooltipData(
                        tooltipRoundedRadius: 30,
                        tooltipBgColor: Colors.grey.shade300,
                        getTooltipItem: (_, __, bar, section) {
                          return BarTooltipItem(
                            '${bar.toY.toMoney()}\n',
                            ApplicationTypography.poppinsRegularDarkGray(14),
                            children: <TextSpan>[
                              TextSpan(
                                text: section == 1 ? 'Plantão' : 'Total',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      touchCallback: (FlTouchEvent event, response) {
                        if (response == null || response.spot == null) {
                          return;
                        }
                        touchedGroupIndex = response.spot!.touchedBarGroupIndex;
                      },
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: bottomTitles,
                          reservedSize: 40,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: showingBarGroups,
                    gridData: FlGridData(show: false),
                    alignment: BarChartAlignment.start,
                  ),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Legend(
                label: 'Plantão',
                onTap: () => {},
                color: ApplicationColors.baseBlue02,
              ),
              Legend(
                label: 'Total',
                onTap: () {},
                color: ApplicationColors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget bottomTitles(double value, TitleMeta meta) {
    final Widget text = Text(
      titles[value.toInt()],
      style: const TextStyle(
        color: Color(0xff7589a2),
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    );

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10, //margin top
      child: text,
    );
  }

  BarChartGroupData makeGroupData(int x, double y1, double y2) {
    return BarChartGroupData(
      barsSpace: 5,
      x: x,
      barRods: [
        BarChartRodData(
          toY: 0,
          color: rightBarColor,
          width: 4,
        ),
        BarChartRodData(
          toY: y1,
          color: leftBarColor,
          width: width,
        ),
        BarChartRodData(
          toY: y2,
          color: rightBarColor,
          width: width2,
        ),
        BarChartRodData(
          toY: 0,
          color: rightBarColor,
          width: 4,
        ),
      ],
    );
  }
}
