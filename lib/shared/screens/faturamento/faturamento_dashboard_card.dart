import 'package:caveo/shared/components/date_filter.dart';
import 'package:caveo/shared/components/error_state.dart';
import 'package:caveo/shared/components/page_indicator.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/faturamento_analytics_model.dart';
import 'package:caveo/shared/providers/analytics_filter_provider.dart';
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
  final GlobalKey _dateFilterKey = GlobalKey(debugLabel: '_dateFilterStateKey');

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

  Widget _buildFilterLabel(AnalyticsFilterProvider filter) {
    Color filterColor = Color(0xFF003897);
    final range = DateFilterModel.from(filter.start, filter.end);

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
          range.title,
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
    return Consumer<AnalyticsFilterProvider>(builder: (context, filter, child) {
      return DateFilter(
        key: _dateFilterKey,
        flex: 0,
        child: _buildFilterLabel(filter),
        initialValue: DateFilterModel.from(filter.start, filter.end),
        onChanged: (dateFilterModel) {
          filter.change(
              start: dateFilterModel.interval.start,
              end: dateFilterModel.interval.end);
        },
      );
    });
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
    return Consumer<AnalyticsFilterProvider>(builder: (context, filter, child) {
      AnalyticsService service = Provider.of<AnalyticsService>(context, listen: false);
      print('\n xxx filter.toQueryParameters()='+filter.toQueryParameters().toString());
      return FutureBuilder(
        future: service.faturamentoPorMes(params: filter.toQueryParameters()),
        builder: (BuildContext context,
            AsyncSnapshot<FaturamentoAnalytics> snapshot) {
              print('xxx trecho rodou start='+filter.start.toString());
              print('xxx trecho rodou end='+filter.end.toString());
          if (snapshot.hasError)
            return ErrorState.generic(error: snapshot.error);

          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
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
    });
  }
}
