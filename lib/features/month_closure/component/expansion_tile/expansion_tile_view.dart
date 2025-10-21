import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/utils/constants.dart';
import '../../models/expansion_item.dart';
import '../extract_review.dart';

abstract class ExpansionTileViewModelProtocol with ChangeNotifier {
  bool get isExpanded;
  bool get isNotExpense;
  List<ExpansionItem> get items;
  void onExpansionChanged(bool? isExpanded);
}

class ExpansionTileView<ViewModel extends ExpansionTileViewModelProtocol>
    extends StatelessWidget {
  final String title;
  final String amount;
  final ViewModel viewModel;

  const ExpansionTileView({
    super.key,
    required this.title,
    required this.amount,
    required this.viewModel,
  });

  Color get _colorTrailing {
    return viewModel.isNotExpense
        ? ApplicationColors.baseBlue01
        : ApplicationColors.lightRed;
  }

  Widget get _selectIcon {
    if (viewModel.isNotExpense) {
      return SvgPicture.asset(Constants.icPaperMoneyPath);
    }

    return SvgPicture.asset(Constants.icExpensesPath);
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(
        context,
      ).copyWith(dividerColor: ApplicationColors.transparent),
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          return ExpansionTile(
            onExpansionChanged: viewModel.onExpansionChanged,
            childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
            title: Row(
              children: [
                _selectIcon,
                const SizedBox(width: 16),
                Text(
                  title,
                  style: AppFonts.golosTextRegular(16, AppColors.grey),
                ),
                const SizedBox(width: 16),
                SvgPicture.asset(Constants.icAngleDownPath),
              ],
            ),
            trailing: Text(
              amount,
              style: AppFonts.golosTextRegular(16, _colorTrailing),
            ),
            children: [ExtractReview(items: viewModel.items)],
          );
        },
      ),
    );
  }
}
