import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class SuggestionItemViewModelProtocol {
  String get title;
  void didTapSuggestion();
  void didTapDeleteSuggestion();
}

class SuggestionItemView extends StatelessWidget {
  final SuggestionItemViewModelProtocol viewModel;

  const SuggestionItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.cover,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkGrey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
          child: Row(
            children: [
              InkWell(
                onTap: viewModel.didTapSuggestion,
                child: Text(
                  viewModel.title,
                  style: AppFonts.golosTextMedium(12, AppColors.white),
                ),
              ),
              IconButton(
                padding: const EdgeInsets.only(left: 12),
                constraints: const BoxConstraints(),
                onPressed: viewModel.didTapDeleteSuggestion,
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppColors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
