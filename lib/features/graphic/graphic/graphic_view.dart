import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import 'graphic_view_controller.dart';

abstract class GraphicViewModeProtocol extends ChangeNotifier {
  void didTap();
  bool get isLoading;
  double getAmount(int index);
  String dateCurrentt();
}

class GraphicView extends StatelessWidget {
  final GraphicProtocol viewModel;

  const GraphicView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dataMap = <String, double>{'Faturado': viewModel.getAmount(1), 'Não Faturados': viewModel.getAmount(0)};
    final colorList = <Color>[Colors.greenAccent, Colors.amber];

    return Expanded(
      flex: 7,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (context, snapshot) {
            if (viewModel.isLoading) return const LoadingPlaceholder();
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const Text('Faturamento', style: ApplicationTypography.label),
                      const SizedBox(width: 6),
                      Row(
                        children: [
                          InkWell(
                            child: const Icon(Icons.refresh, color: ApplicationColors.baseBlue01, size: 16),
                            onTap: viewModel.didTap,
                          ),
                          const SizedBox(width: 8),
                          Text(viewModel.dateCurrentt(), style: ApplicationTypography.labelGraphicDate),
                        ],
                      )
                    ],
                  ),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        const Image(image: AssetImage('assets/credit-card.png')),
                        const SizedBox(height: 20),
                        Text('R\$ ${viewModel.getAmount(1)}', style: ApplicationTypography.segoeSemiBoldDarkGray(22)),
                        const SizedBox(height: 20),
                        Text('Faturados', style: ApplicationTypography.segoeSemiBoldGray(16)),
                      ],
                    ),
                    PieChart(
                      chartValuesOptions: const ChartValuesOptions(
                        decimalPlaces: 2,
                        chartValueBackgroundColor: Colors.white,
                        showChartValues: false,
                      ),
                      chartLegendSpacing: 20,
                      initialAngleInDegree: 90,
                      ringStrokeWidth: 15,
                      chartRadius: 230,
                      animationDuration: const Duration(seconds: 2),
                      dataMap: dataMap,
                      colorList: colorList,
                      chartType: ChartType.ring,
                      baseChartColor: Colors.black.withOpacity(0.15),
                      legendOptions: const LegendOptions(
                        showLegends: false,
                        showLegendsInRow: true,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 15,
                        width: 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('Não faturado'),
                      const SizedBox(width: 8),
                      Container(
                        height: 15,
                        width: 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.greenAccent,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('Faturado')
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
