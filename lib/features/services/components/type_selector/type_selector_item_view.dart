import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/svg_viewer.dart';

abstract class TypeSelectorItemViewModelProtocol {
  String get iconPath;
  String get title;

  void didTapTypeItem();
}

class TypeSelectorItemView extends StatelessWidget {
  final TypeSelectorItemViewModelProtocol viewModel;

  const TypeSelectorItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: viewModel.didTapTypeItem,
      child: SizedBox(
        height: 56,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.whiteGrey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                child: Center(child: SvgViewer(assetPath: viewModel.iconPath)),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  viewModel.title,
                  style: AppFonts.golosTextMedium(14, AppColors.darkGrey04),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.darkerGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
