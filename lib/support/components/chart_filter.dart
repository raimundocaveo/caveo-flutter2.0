import 'package:flutter/material.dart';

import '../styles/application_typography.dart';
import '../utils/localize.dart';

class ChartFilter extends StatelessWidget {
  final DateTime? date;
  final Function(int index) onTapList;

  const ChartFilter({super.key, this.date, required this.onTapList});

  String option(int index) {
    switch (index) {
      case 0:
        return 'Semanal';
      case 1:
        return 'Mensal';
      case 2:
        return 'Anual';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                l10n.chooseADateLabel,
                style: ApplicationTypography.segoeSemiBoldDarkGray(24),
              ),
            ),
            const Divider(
              height: 2,
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: ((_, index) {
                return ListTile(
                  title: Text(option(index)),
                  onTap: () {
                    onTapList(index);
                  },
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
