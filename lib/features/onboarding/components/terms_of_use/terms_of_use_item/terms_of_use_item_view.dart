import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';

abstract class TermsOfUseItemViewModelProtocol {
  String get title;
  String get subtitle;
}

class TermsOfUseItemView extends StatelessWidget {
  final TermsOfUseItemViewModelProtocol viewModel;

  const TermsOfUseItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Icon(
            FontAwesomeIcons.check,
            color: AppColors.green,
            size: 20,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.title,
                  style: AppFonts.golosTextBold(12, AppColors.black),
                ),
                Text(
                  viewModel.subtitle,
                  style: AppFonts.golosTextRegular(12, AppColors.darkGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
