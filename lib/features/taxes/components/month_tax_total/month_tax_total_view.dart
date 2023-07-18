import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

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
    super.key,
    required this.color,
    required this.label,
    required this.viewModel,
  });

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
                style: AppFonts.golosTextSemiBold(10, color),
              ),
              TextSpan(
                text: viewModel.value,
                style: AppFonts.golosTextSemiBold(16, color),
              ),
              TextSpan(
                text: viewModel.cents,
                style: AppFonts.golosTextSemiBold(10, color),
              ),
            ]),
          ),
          Text(
            label,
            style: AppFonts.golosTextRegular(13, AppColors.lightGrey01),
          ),
        ],
      ),
    );
  }
}
