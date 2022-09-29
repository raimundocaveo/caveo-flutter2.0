import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/localize.dart';
import 'billing_chart_view.dart';

abstract class BillingChartProtocol extends BillingChartViewModeProtocol {
  void getInvoicing();
  void Function() onGetStartGraphicMonth;
  void Function() onSuccessGraphicMonth;
  void Function(String error) onFailureGraphicMonth;
}

class BillingChartViewController extends StatefulWidget {
  final BillingChartProtocol viewModel;

  const BillingChartViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<BillingChartViewController> createState() => _BillingChartViewControllerState();
}

class _BillingChartViewControllerState extends State<BillingChartViewController> {
  bool _isLoading = true;

  @override
  void initState() {
    _bind();
    widget.viewModel.getInvoicing();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Expanded(
        flex: 7,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: const LoadingPlaceholder(),
        ),
      );
    }

    return BillingChartView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onGetStartGraphicMonth = () {
      if (mounted) setState(() => _isLoading = false);
    };

    widget.viewModel.onSuccessGraphicMonth = () {
      if (mounted) setState(() => _isLoading = false);
    };

    widget.viewModel.onFailureGraphicMonth = (error) {
      final l10n = Localize.instance.l10n;
      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };
  }
}
