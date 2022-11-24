import 'package:flutter/material.dart';

import '../../shared/utils/gradients.dart';
import '../extensions/date_time_formatter.dart';
import '../extensions/string_formatter.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class MonthViewItemWidget extends StatelessWidget {
  final String year;
  final void Function(DateTime date) onTap;
  final String monthName;

  const MonthViewItemWidget({
    super.key,
    required this.onTap,
    required this.year,
    required this.monthName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Relatório Mensal'),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0, left: 24, right: 24),
        child: ListView.separated(
          // physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => const Divider(),
          shrinkWrap: true,
          itemCount: 12,
          itemBuilder: ((context, index) {
            return InkWell(
              onTap: () => onTap(DateTime(2022, index + 1)),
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
                          buildMonthName(index + 1),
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
                  const Spacer(),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  String buildMonthName(int index) {
    return DateTime(2022, index).monthName().capitalized();
  }
}
