import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class CityItemViewModelProtocol {
  String get cityName;
  String get state;

  void didTapCity();
}

class CityItemView extends StatelessWidget {
  final CityItemViewModelProtocol viewModel;

  const CityItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: viewModel.didTapCity,
      child: Container(
        height: 60,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.black.withAlpha(31)), // 0.122 * 255 = 31
        ),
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
                child: const Icon(
                  FontAwesomeIcons.city,
                  color: AppColors.blueHight,
                  size: 16,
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
                        viewModel.cityName,
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.golosTextMedium(14, AppColors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        viewModel.state,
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
