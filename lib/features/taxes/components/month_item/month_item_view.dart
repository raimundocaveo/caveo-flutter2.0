import 'package:flutter/material.dart';

import '../../../../models/month_taxes_simple.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';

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
  final double? padding; // Adicionado 'final'

  const MonthItemView({ // Adicionado 'const'
    super.key,
    this.padding,
    required this.viewModel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding ?? 0),
      child: InkWell(
        onTap: () => onPressed(viewModel.month),
        child: Row(
          children: [
            SvgViewer(
              assetPath: Constants.icDividerPath,
              color: viewModel.statusColor,
            ),
            const SizedBox(width: 12),
            Expanded( // Melhoramento: Wrapped Column with Expanded
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    viewModel.monthName,
                    style: AppFonts.golosTextRegular(14, AppColors.darkGrey01),
                  ),
                  Text(
                    viewModel.year,
                    style: AppFonts.golosTextRegular(12, AppColors.lightGrey04),
                  ),
                ],
              ),
            ),
            Text(
              viewModel.value,
              style: AppFonts.golosTextRegular(14, AppColors.darkGrey01),
            ),
          ],
        ),
      ),
    );
  }
}
