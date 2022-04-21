import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../components/date_filter.dart';
import '../../components/page_indicator.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/faturamento_analytics_model.dart';
import '../../providers/analytics_filter_provider.dart';
import '../../services/analytics_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/check_function.dart';
import 'charts/faturamento_geral_widget.dart';
import 'charts/faturamento_por_mes_widget.dart';

class FaturamentoDashboardCard extends StatefulWidget {
  @override
  _FaturamentoDashboardCardState createState() => _FaturamentoDashboardCardState();
}

class _FaturamentoDashboardCardState extends State<FaturamentoDashboardCard> {
  final GlobalKey _dateFilterKey = GlobalKey(debugLabel: '_dateFilterStateKey');

  PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        PageIndicator(
          positionIndex: 0,
          currentIndex: currentIndex,
        ),
        const SizedBox(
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
      'Faturamento',
      style: TextStyles.label,
    );
  }

  Widget _buildFilterLabel(AnalyticsFilterProvider filter) {
    Color filterColor = const Color(0xFF003897);
    final range = DateFilterModel.from(filter.start, filter.end);
    return Row(
      children: [
        Icon(
          CaveoIcons.calendar,
          size: 16,
          color: filterColor,
        ),
        const SizedBox(
          width: 2,
        ),
        Text(
          range.title,
          style: Theme.of(context).textTheme.caption.copyWith(color: filterColor),
        ),
        const SizedBox(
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
          filter.change(start: dateFilterModel.interval.start, end: dateFilterModel.interval.end);
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16, right: 30, left: 30),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _buildHeader(),
          Consumer<AnalyticsFilterProvider>(builder: (context, filter, child) {
            AnalyticsService service = Provider.of<AnalyticsService>(context, listen: false);
            return FutureBuilder(
              future: service.faturamentoPorMes(params: filter.toQueryParameters(), force: false),
              builder: (BuildContext context, AsyncSnapshot<FaturamentoAnalytics> snapshot) {
                if (snapshot.hasError) {
                  CheckFunctions.logoutUserIfNotAuthenticated(context);
                }

                if (!snapshot.hasData) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Center(),
                    ],
                  );
                }

                final data = snapshot.data;

                return Expanded(
                  child: PageView(
                      onPageChanged: onChangedFunction,
                      controller: _pageController,
                      children: <Widget>[FaturamentoGeralWidget(data: data), FaturamentoPorMesWidget(data: data)]),
                );
              },
            );
          }),
          _buildPaginator()
        ]),
      ),
    );
  }
}
