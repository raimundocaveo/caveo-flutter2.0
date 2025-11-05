import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/utils/datetime_util.dart';
import '../extensions/date_time_formatter.dart';
import '../extensions/modal_bottom_sheet_extensions.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';
import 'date_selector.dart';
import 'outlined_filter_button.dart';

class ChartFilter extends StatefulWidget {
  final Function(DateTime starTime, DateTime endTime) onSelectDate;

  const ChartFilter({super.key, required this.onSelectDate});

  @override
  State<ChartFilter> createState() => _ChartFilterState();
}

class _ChartFilterState extends State<ChartFilter> {
  String selectGroup = '';
  DateTime endDatetime = DateTime.now();
  DateTime startDatetime = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                l10n.chartFilterPeriodLabel,
                style: AppFonts.golosTextMedium(18, AppColors.darkGrey),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              children: [
                OutlinedFilterButton(
                  selectGroup: selectGroup,
                  label: l10n.chartFilter15DaysLabel,
                  onTap: () => _didTapSubtractDate(group: l10n.chartFilter15DaysLabel),
                ),
                OutlinedFilterButton(
                  selectGroup: selectGroup,
                  label: l10n.chartFilter30DaysLabel,
                  onTap: () => _didTapSubtractDate(group: l10n.chartFilter30DaysLabel),
                ),
                OutlinedFilterButton(
                  selectGroup: selectGroup,
                  label: l10n.chartFilter60DaysLabel,
                  onTap: () => _didTapSubtractDate(group: l10n.chartFilter60DaysLabel),
                ),
                OutlinedFilterButton(
                  selectGroup: selectGroup,
                  label: l10n.chartFilter90DaysLabel,
                  onTap: () => _didTapSubtractDate(group: l10n.chartFilter90DaysLabel),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              l10n.chartFilterSpecificPeriodLabel,
              style: AppFonts.golosTextMedium(12, AppColors.grey),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: DateSelector(
                    label: l10n.chartFilterFromLabel,
                    dateFormat: startDatetime.yMd(),
                    onTap: () => _selectDate(isStartDate: true),
                  ),
                ),
                Expanded(
                  child: DateSelector(
                    label: l10n.chartFilterToLabel,
                    dateFormat: endDatetime.yMd(),
                    onTap: () => _selectDate(isStartDate: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      height: 44,
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: ApplicationColors.lightGrey02),
                      ),
                      child: Center(
                        child: Text(
                          l10n.chartFilterCancelLabel,
                          style: AppFonts.golosTextMedium(14, AppColors.lightGrey02),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => widget.onSelectDate(startDatetime, endDatetime),
                    child: Container(
                      height: 44,
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ApplicationColors.green,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Center(
                        child: Text(
                          l10n.chartFilterApplyLabel,
                          style: AppFonts.golosTextMedium(14, AppColors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _didTapSubtractDate({required String group}) {
    final days = group.split(' ').elementAt(1);

    startDatetime = DateTime.now().subtract(Duration(days: int.parse(days)));

    setState(() {
      selectGroup = group;
    });
  }

  Future<void> _selectDate({required bool isStartDate}) async {
    final datetime = await showCalendarBottomSheet(
      firstDay: DateTime(2020),
      lastDay: DateTime.now().addYears(10),
    );

    if (datetime != null) {
      setState(() {
        if (isStartDate) {
          startDatetime = datetime;
        } else {
          endDatetime = datetime;
        }
      });
    }
  }
}
