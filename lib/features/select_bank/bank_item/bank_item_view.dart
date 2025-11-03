import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class BankItemViewModelProtocol {
  String get bankName;
  String get bankCode;
  void didTapBank();
}

class BankItemView extends StatelessWidget {
  final BankItemViewModelProtocol viewModel;
  const BankItemView({
    super.key,
    required this.viewModel,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.black.withAlpha(31)), // 0.122 * 255 = 31
      ),
      child: InkWell(
        onTap: viewModel.didTapBank,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue.withAlpha(102), // 0.4 * 255 = 102
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const SvgViewer(
                  assetPath: Constants.icBankPath,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        viewModel.bankName,
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.golosTextMedium(14, AppColors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        viewModel.bankCode,
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.golosTextRegular(12, AppColors.lightGrey01),
                      )
                    ],
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 24,
                color: AppColors.black.withAlpha(66), // 0.259 * 255 = 66
              ),
            ],
          ),
        ),
      ),
    );
  }
}
