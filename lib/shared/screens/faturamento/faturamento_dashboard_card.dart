import 'package:caveo/shared/components/page_indicator.dart';
import 'package:caveo/shared/screens/faturamento/charts/faturamento_geral_widget.dart';
import 'package:caveo/shared/screens/faturamento/charts/faturamento_por_mes_widget.dart';
import 'package:flutter/material.dart';

class FaturamentoDashboardCard extends StatefulWidget {
  @override
  _FaturamentoDashboardCardState createState() =>
      _FaturamentoDashboardCardState();
}

class _FaturamentoDashboardCardState extends State<FaturamentoDashboardCard> {
  PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: 0,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  onChangedFunction(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  Widget buildIndicatorRow() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        PageIndicator(
          positionIndex: 0,
          currentIndex: currentIndex,
        ),
        SizedBox(
          width: 8.0,
        ),
        PageIndicator(
          positionIndex: 1,
          currentIndex: currentIndex,
        ),
      ],
    );
  }

  Widget _buildPaginator() {
    return buildIndicatorRow();
  }

  Widget _buildHeader() {
    return Row(children: [
      Text("Faturamento"),
      Text("Últimos 3 meses")
    ],);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          _buildHeader(),
          Expanded(
              child: PageView(
                  onPageChanged: onChangedFunction,
                  controller: _pageController,
                  children: <Widget>[
                FaturamentoGeralWidget(),
                FaturamentoPorMesWidget()
              ])),
          _buildPaginator()
        ]),
      ),
    );
  }
}
