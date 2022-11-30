import 'package:flutter/material.dart';

import '../extensions/date_time_formatter.dart';
import '../extensions/string_formatter.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../styles/decorations/box_decorations.dart';
import '../utils/localize.dart';

class MonthViewItemWidget extends StatelessWidget {
  final String year;
  final String month;
  final void Function(DateTime date) onTap;

  const MonthViewItemWidget({
    super.key,
    required this.onTap,
    required this.year,
    required this.month,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.monthlyReportTitle),
        flexibleSpace: Container(decoration: BoxDecorationApp.baseGradientBackground),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: ListView.separated(
          separatorBuilder: (_, __) {
            return const Divider();
          },
          shrinkWrap: true,
          itemCount: int.parse(month),
          itemBuilder: (_, index) {
            return GestureDetector(
              onTap: () => onTap(DateTime(2022, index + 2)),
              child: Row(
                children: [
                  Container(
                    height: 40,
                    width: 4,
                    color: ApplicationColors.baseBlue02,
                  ),
                  const SizedBox(width: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _buildMonthName(index),
                          style: ApplicationTypography.poppinsSemiBoldDarkGray(20),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          year,
                          style: ApplicationTypography.poppinsRegularDarkGray(20),
                        ),
                      ],
                    ),
                  ),
                  //  const Spacer(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _buildMonthName(int monthNumber) {
    return DateTime(2022, monthNumber + 1).monthName().capitalized();
  }
}
