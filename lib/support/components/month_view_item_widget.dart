import 'package:flutter/material.dart';

import '../extensions/date_time_formatter.dart';
import '../extensions/string_formatter.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';
import 'default_scaffold.dart';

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

    return DefaultScaffold(
      title: l10n.monthlyReportTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: ListView.separated(
          separatorBuilder: (_, __) => const Divider(),
          itemCount: int.parse(month),
          itemBuilder: (_, index) {
            return ListTile(
              onTap: () {
                final monthNumber = index + 1;
                onTap(DateTime(int.parse(year), monthNumber));
              },
              minLeadingWidth: 6,
              leading: Container(
                height: 40,
                width: 4,
                color: ApplicationColors.baseBlue02,
              ),
              title: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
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
            );
          },
        ),
      ),
    );
  }

  String _buildMonthName(int monthNumber) {
    return DateTime(int.parse(year), monthNumber + 1).monthName().capitalized();
  }
}
