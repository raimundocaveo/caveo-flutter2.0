import 'package:flutter/material.dart';

import '../../../../models/tax.dart';
import '../../../../support/styles/application_typography.dart';

abstract class TaxItemViewModelProtocol {
  Tax get tax;
  String get name;
  String get date;
  String get value;
  String get status;
  Color get statusColor;
}

class TaxItemView<ViewModel extends TaxItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final void Function(String id) onPressed;

  const TaxItemView({Key key, @required this.viewModel, @required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(viewModel.tax.id.toString()),
      child: IntrinsicHeight(
        child: Row(
          children: [
            VerticalDivider(
              width: 0,
              thickness: 4,
              color: viewModel.statusColor,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.name,
                  style: ApplicationTypography.segoeSemiBoldGray(16),
                ),
                Text(
                  viewModel.status,
                  style: ApplicationTypography.segoeRegularLightGray01(14),
                ),
              ],
            ),
            const Spacer(),
            Column(
              children: [
                Text(
                  viewModel.value,
                  style: ApplicationTypography.segoeSemiBoldDarkGray(14),
                ),
                Text(
                  viewModel.date,
                  style: ApplicationTypography.segoeRegularLightGray01(14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
