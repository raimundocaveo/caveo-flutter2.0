import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class ServiceItemViewModelProtocol {
  String get monthAbbreviation;
  String get serviceDate;
  String get amount;
  bool get isSelected;

  void didTapService();
}

class ServiceItemView extends StatelessWidget {
  final ServiceItemViewModelProtocol viewModel;

  const ServiceItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => viewModel.didTapService(),
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGrey02.withAlpha(76)), // 0.3 * 255 = 76
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.blueHight.withAlpha(13), // 0.05 * 255 = 12.75
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    viewModel.monthAbbreviation,
                    style: AppFonts.golosTextSemiBold(12, AppColors.baseBlue01),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    viewModel.serviceDate,
                    style: AppFonts.golosTextMedium(14, AppColors.black),
                  ),
                  Text(
                    viewModel.amount,
                    style: AppFonts.golosTextMedium(12, AppColors.baseBlue01),
                  ),
                ],
              ),
              const Spacer(),
              Checkbox(
                shape: const CircleBorder(),
                value: viewModel.isSelected,
                onChanged: (_) => viewModel.didTapService(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
