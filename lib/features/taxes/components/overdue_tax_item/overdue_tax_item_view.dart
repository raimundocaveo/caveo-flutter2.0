import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../../models/overdue_taxes.dart';

abstract class OverdueTaxItemViewModelProtocol {
  OverdueTaxes get tax;
  String get title;
  String get deadline;
  String get value;
  String get status;
  Color get statusColor;
}

class OverdueTaxItemView<ViewModel extends OverdueTaxItemViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final void Function(String id) onPressed;

  const OverdueTaxItemView({super.key, required this.viewModel, required this.onPressed});

   @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(viewModel.tax.id.toString()),
      child: IntrinsicHeight(
        child: Row(
          children: [
            SvgViewer(
              assetPath: Constants.icDividerPath,
              color: viewModel.statusColor,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.title,
                  textAlign: TextAlign.left,
                  style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                ),
                const SizedBox(height: 4),
                Text(
                  viewModel.status,
                  style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  viewModel.value,
                  textAlign: TextAlign.right,
                  style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                ),
                const SizedBox(height: 4),
                Text(
                  viewModel.deadline,
                  textAlign: TextAlign.right,
                  style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
