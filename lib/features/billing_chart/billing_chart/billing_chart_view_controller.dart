import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/localize.dart';
import 'billing_chart_view.dart';

abstract class BillingChartProtocol extends BillingChartViewModeProtocol {
  void getInvoicing({DateTime start, DateTime end});
  void Function()? closeOption;
  void Function()? onTapShowSheet;
  DateTime? Function()? showMonthPicker;
  void Function()? onSuccessGraphicMonth;
  DateTime? Function(int index)? showPickerDate;
  void Function(String error)? onFailureGraphicMonth;
  void updateDate(DateTime start, DateTime end);
}

class BillingChartViewController extends StatefulWidget {
  final BillingChartProtocol viewModel;

  const BillingChartViewController({super.key, required this.viewModel});

  @override
  State<BillingChartViewController> createState() => _BillingChartViewControllerState();
}

class _BillingChartViewControllerState extends State<BillingChartViewController> {
  bool _isLoading = true;

  @override
  void initState() {
    _bind();
    widget.viewModel.getInvoicing(
      start: DateTime(DateTime.now().year, DateTime.now().month),
      end: DateTime(DateTime.now().year, DateTime.now().month + 1, 0),
    );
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

    widget.viewModel.showPickerDate = (index) {
      showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2028),
        initialDatePickerMode: index == 2 ? DatePickerMode.year : DatePickerMode.day,
      ).then((date) {
        if (date != null && index == 0) {
          widget.viewModel.updateDate(date.subtract(Duration(days: date.weekday - 1)), date);
        }

        if (date != null && index == 1) {
          widget.viewModel.updateDate(DateTime(date.year, date.month), DateTime(date.year, date.month + 1, 0));
        }

        if (date != null && index == 2) {
          widget.viewModel.updateDate(
            DateTime(date.year),
            DateTime(date.year, 12, 31),
          );
        }
      });
    };

    widget.viewModel.onTapShowSheet = () {
      showFilterBottomSheet(
        onTap: (index) {
          widget.viewModel.range(index);
        },
      );
    };

    widget.viewModel.closeOption = () {
      Navigator.pop(context);
    };

    widget.viewModel.showMonthPicker = () {
      YearPicker(
        initialDate: DateTime(2021),
        selectedDate: DateTime(2028),
        firstDate: DateTime(2021),
        lastDate: DateTime(2020),
        onChanged: (date) {
          widget.viewModel.updateDate(date, date);
        },
      );
    };
  }
}
