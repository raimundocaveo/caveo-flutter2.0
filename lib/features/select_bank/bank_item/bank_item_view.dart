import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class BankItemViewModelProtocol {
  String? get bankName;
  String? get bankCode;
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
      height: 58,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Colors.black12),
          ),
          padding: EdgeInsets.zero,
          backgroundColor: AppColors.white,
        ),
        onPressed: viewModel.didTapBank,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue.withOpacity(0.4),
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
                        viewModel.bankName ?? '',
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.golosTextMedium(14, AppColors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        viewModel.bankCode ?? '',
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
                color: AppColors.black.withOpacity(0.259),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
