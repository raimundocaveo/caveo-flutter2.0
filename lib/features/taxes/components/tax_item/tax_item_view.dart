import 'package:flutter/material.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';

abstract class TaxItemViewModelProtocol {
  String get name;
  String get date;
  String get value;
  String get status;
}

class TaxItemView<ViewModel extends TaxItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const TaxItemView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          const VerticalDivider(
            width: 0,
            thickness: 4,
            color: ApplicationColors.green,
          ),
          const SizedBox(width: 8),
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
    );
  }
}
