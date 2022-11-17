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
        return 'Mensal';
      case 1:
        return 'Anual';
      case 2:
        return 'Selecione um período';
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
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  l10n.chooseADateLabel,
                  style: ApplicationTypography.segoeSemiBoldDarkGray(20),
                ),
              ),
            ),
            const Divider(height: 2),
            ListView.builder(
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (_, index) {
                return ListTile(
                  title: Text(option(index)),
                  onTap: () {
                    onTapList(index);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
