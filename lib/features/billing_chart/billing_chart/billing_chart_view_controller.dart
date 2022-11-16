import 'package:flutter/material.dart';

import '../../../support/components/date_month_picker.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/chart_error_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import 'billing_chart_view.dart';

abstract class BillingChartProtocol extends BillingChartViewModeProtocol {
  void Function()? closeOption;
  void Function()? onTapShowSheet;
  void Function()? showMonthPicker;
  DateTime? Function()? showYearPicker;
  void Function()? onSuccessGraphicMonth;
  DateTime? Function()? showWeekPickerDate;
  void Function(String error)? onFailureGraphicMonth;

  void updateDate(DateTime start, DateTime end);
  void getInvoicing({DateTime startDateInvoice, DateTime endDateInvoice});
}

class BillingChartViewController extends StatefulWidget {
  final BillingChartProtocol viewModel;

  const BillingChartViewController({super.key, required this.viewModel});

  @override
  State<BillingChartViewController> createState() => _BillingChartViewControllerState();
}

class _BillingChartViewControllerState extends State<BillingChartViewController> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    _bind();
    widget.viewModel.getInvoicing();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const LoadingPlaceholder();

    if (_hasError) return const ChartErrorPlaceholder();

    return BillingChartView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessGraphicMonth = () {
      if (mounted) setState(() => _isLoading = false);
    };

    widget.viewModel.onFailureGraphicMonth = (error) {
      final l10n = Localize.instance.l10n;
      if (mounted) setState(() => _isLoading = false);

      if (mounted) setState(() => _hasError = true);
    };

    widget.viewModel.showWeekPickerDate = () {
      final l10n = Localize.instance.l10n;
      showDateRangePicker(
        context: context,
        lastDate: DateTime(2028),
        firstDate: DateTime(2020),
        initialEntryMode: DatePickerEntryMode.calendarOnly,
        builder: ((context, child) {
          return Theme(
            data: ThemeData(
              backgroundColor: ApplicationColors.baseBlue02,
            ),
            child: child ?? Container(),
          );
        }),
      ).then(
        (date) {
          if (date != null && date.end.day - date.start.day <= 6) {
            widget.viewModel.updateDate(date.start, date.end);
          } else {
            showDefaultDialog(
              headTitle: l10n.errorDateWeekTitle,
              content: l10n.invalidDateWeekMessage,
            );
          }
        },
      );
    };

    widget.viewModel.onTapShowSheet = () {
      showFilterBottomSheet(
        onTap: (index) {
          widget.viewModel.chooseFilter(index);
        },
      );
    };

    widget.viewModel.closeOption = () {
      Navigator.pop(context);
    };

    widget.viewModel.showYearPicker = () {
      showDialog(
        context: context,
        builder: (_) {
          return Dialog(
            child: SizedBox(
              height: 250,
              child: YearPicker(
                lastDate: DateTime(2028),
                firstDate: DateTime(2020),
                initialDate: DateTime.now(),
                selectedDate: DateTime(2022),
                onChanged: (date) {
                  widget.viewModel.updateDate(
                    DateTime(date.year),
                    DateTime(date.year, 12, 31),
                  );
                },
              ),
            ),
          );
        },
      );
    };
    widget.viewModel.showMonthPicker = () {
      showDialog(
        context: context,
        builder: (_) {
          return Dialog(
            child: DateMonthPicker(
              onTap: (date) {
                widget.viewModel.updateDate(date, DateTime(date.year, date.month + 1, 0));
                widget.viewModel.closeOption?.call();
              },
            ),
          );
        },
      );
    };
  }
}
