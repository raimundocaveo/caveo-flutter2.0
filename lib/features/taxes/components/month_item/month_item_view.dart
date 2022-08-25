import 'package:flutter/material.dart';

import '../../../../models/month_taxes_simple.dart';
import '../../../../support/styles/application_typography.dart';

abstract class MonthItemViewModelProtocol {
  String get year;
  String get value;
  String get monthName;
  Color get statusColor;
  MonthTaxesSimple get month;
}

class MonthItemView<ViewModel extends MonthItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final void Function(MonthTaxesSimple month) onPressed;

  const MonthItemView({
    Key key,
    @required this.viewModel,
    @required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(viewModel.month),
      child: IntrinsicHeight(
        child: Row(
          children: [
            VerticalDivider(
              width: 0,
              thickness: 4,
              color: viewModel.statusColor,
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    viewModel.monthName,
                    style: ApplicationTypography.poppinsSemiBoldDarkGray(20),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    viewModel.year,
                    style: ApplicationTypography.poppinsRegularDarkGray(20),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Text(
              viewModel.value,
              style: ApplicationTypography.segoeSemiBoldDarkGray(16),
            ),
          ],
        ),
      ),
    );
  }
}
