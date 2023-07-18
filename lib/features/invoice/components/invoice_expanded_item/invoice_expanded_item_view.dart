import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../../models/expanded_item.dart';
import '../expanded_tile_item.dart';

abstract class InvoiceExpandedItemViewModelProtocol {
  String get title;
  String get iconPath;
  String get amountItems;
  List<ExpandedItem> get expandedItem;
}

class InvoiceExpandedItemView extends StatelessWidget {
  final double opacity;

  final InvoiceExpandedItemViewModelProtocol viewModel;

  const InvoiceExpandedItemView({
    super.key,
    this.opacity = 1,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: AppColors.transparent,
          splashColor: AppColors.transparent,
          highlightColor: AppColors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          title: Row(
            children: [
              SvgViewer(
                height: 24,
                assetPath: viewModel.iconPath,
                colorFilter: const ColorFilter.mode(AppColors.grey, BlendMode.srcIn),
              ),
              const SizedBox(width: 8),
              Text(
                viewModel.title,
                style: AppFonts.golosTextRegular(14, AppColors.grey),
              ),
            ],
          ),
          trailing: UnconstrainedBox(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    viewModel.amountItems,
                    style: AppFonts.golosTextRegular(16, AppColors.grey),
                  ),
                ),
                const SvgViewer(
                  assetPath: Constants.icAngleDownPath,
                  colorFilter: ColorFilter.mode(AppColors.grey, BlendMode.srcIn),
                ),
              ],
            ),
          ),
          children: viewModel.expandedItem.map((expandedItem) {
            return ExpandedTileItem(
              title: expandedItem.title,
              subtitle: expandedItem.subtitle,
            );
          }).toList(),
        ),
      ),
    );
  }
}
