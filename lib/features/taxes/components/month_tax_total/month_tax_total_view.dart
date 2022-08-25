import 'package:flutter/material.dart';

import '../../../../support/styles/application_typography.dart';

abstract class MonthTaxTotalViewModelProtocol {
  String get cents;
  String get value;
  String get currency;
}

class MonthTaxTotalView<ViewModel extends MonthTaxTotalViewModelProtocol> extends StatelessWidget {
  final Color color;
  final String label;
  final ViewModel viewModel;

  const MonthTaxTotalView({
    Key key,
    this.color,
    this.label,
    @required this.viewModel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(children: [
              TextSpan(
                text: viewModel.currency,
                style: ApplicationTypography.segoeSemiBold(10, color),
              ),
              TextSpan(
                text: viewModel.value,
                style: ApplicationTypography.segoeSemiBold(16, color),
              ),
              TextSpan(
                text: viewModel.cents,
                style: ApplicationTypography.segoeSemiBold(10, color),
              ),
            ]),
          ),
          Text(
            label,
            style: ApplicationTypography.segoeRegularLightGray01(13),
          ),
        ],
      ),
    );
  }
}
