import 'package:caveo/shared/components/page_indicator.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/faturamento_analytics_model.dart';
import 'package:caveo/shared/screens/faturamento/charts/faturamento_geral_widget.dart';
import 'package:caveo/shared/screens/faturamento/charts/faturamento_por_mes_widget.dart';
import 'package:caveo/shared/services/analytics_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildTitle(), _buildFilterButton()],
    );
  }

  Widget _buildTitle() {
    return Text(
      "Faturamento",
      style: Theme.of(context).textTheme.caption,
    );
  }

  Widget _buildFilterLabel() {
    Color filterColor = Color(0xFF003897);
    return Row(
      children: [
        Icon(
          CaveoIcons.calendar,
          size: 16,
          color: filterColor,
        ),
        SizedBox(
          width: 2,
        ),
        Text(
          "Últimos 3 meses",
          style:
              Theme.of(context).textTheme.caption.copyWith(color: filterColor),
        ),
        SizedBox(
          width: 2,
        ),
        Icon(
          Icons.arrow_drop_down,
          size: 16,
          color: filterColor,
        ),
      ],
    );
  }

  Widget _buildFilterButton() {
    return GestureDetector(
      child: _buildFilterLabel(),
      onTap: () async {
        _showDatePicker(context);
      },
    );
  }

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      helpText: ("Confirme a data"),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000, 1),
      lastDate: DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          _buildHeader(),
          _buildCharts(context),
          _buildPaginator()
        ]),
      ),
    );
  }

  Widget _buildCharts(BuildContext context) {
    AnalyticsService service = Provider.of<AnalyticsService>(context, listen: false);

    return FutureBuilder(
      future: service.faturamentoPorMes(),
      builder: (BuildContext context, AsyncSnapshot<FaturamentoAnalytics> snapshot) {

        if(snapshot.hasError) {          
          print(snapshot.error);
          return Center(child: Text("Error"),);
        }

        if(!snapshot.hasData) {
          return Center(child: CircularProgressIndicator(),);
        }

        final data = snapshot.data;

        return Expanded(
            child: PageView(
                onPageChanged: onChangedFunction,
                controller: _pageController,
                children: <Widget>[
              FaturamentoGeralWidget(data: data),
              FaturamentoPorMesWidget(data: data)
            ]));
      },
    );
  }
}
