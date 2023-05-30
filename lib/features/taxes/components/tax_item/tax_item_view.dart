import 'package:flutter/material.dart';

import '../../../../models/tax.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';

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

  const TaxItemView({super.key, required this.viewModel, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(viewModel.tax.id.toString()),
      child: IntrinsicHeight(
        child: Row(
          children: [
            SvgViewer(
              assetPath: Constants.icDividerPath,
              colorFilter: ColorFilter.mode(viewModel.statusColor, BlendMode.srcIn),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.name,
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
              children: [
                Text(
                  viewModel.value,
                  style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                ),
                const SizedBox(height: 4),
                Text(
                  viewModel.date,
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
