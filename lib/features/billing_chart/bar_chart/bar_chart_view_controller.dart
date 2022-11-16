import 'package:flutter/material.dart';

import '../../../support/placeholders/chart_error_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import 'bar_chart_view.dart';

abstract class BarChartProtocol extends BarChartViewModelProtocol {
  void buildChart();
  void Function()? onSuccessGraphicMonth;
  void Function(String error)? onFailureGraphicMonth;
}

class BarChartViewController<ViewModel extends BarChartProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const BarChartViewController({super.key, required this.viewModel});

  @override
  State<BarChartViewController> createState() => _BarChartViewControllerState();
}

class _BarChartViewControllerState extends State<BarChartViewController> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    _bind();
    widget.viewModel.buildChart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const LoadingPlaceholder();

    if (_hasError) return const ChartErrorPlaceholder();

    return BarChartView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessGraphicMonth = () {
      if (mounted) setState(() => _isLoading = false);
    };

    widget.viewModel.onFailureGraphicMonth = (error) {
      if (mounted) setState(() => _isLoading = false);

      if (mounted) setState(() => _hasError = true);
    };
  }
}
