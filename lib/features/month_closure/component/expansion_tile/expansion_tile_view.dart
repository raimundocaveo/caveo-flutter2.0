import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../models/expansion_item.dart';
import '../extract_review.dart';

abstract class ExpansionTileViewModelProtocol with ChangeNotifier {
  bool get isExpanded;
  bool get isNotExpense;
  List<ExpansionItem> get items;
  void onExpansionChanged(bool? isExpanded);
}

class ExpansionTileView<ViewModel extends ExpansionTileViewModelProtocol> extends StatelessWidget {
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
    return viewModel.isNotExpense ? ApplicationColors.baseBlue01 : ApplicationColors.lightRed;
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: ApplicationColors.transparent),
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return ExpansionTile(
            onExpansionChanged: viewModel.onExpansionChanged,
            childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
            trailing: Text(
              amount,
              style: ApplicationTypography.poppinsSemiBold(16, _colorTrailing),
            ),
            title: Row(
              children: [
                const SizedBox(width: 8),
                Text(
                  title,
                  style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.darkGray),
                ),
                const SizedBox(width: 8),
                _iconExpansionTileWidget(),
              ],
            ),
            children: [ExtractReview(items: viewModel.items)],
          );
        },
      ),
    );
  }

  Widget _iconExpansionTileWidget() {
    if (viewModel.isExpanded) return const Icon(FontAwesomeIcons.chevronUp, size: 16);

    return const Icon(FontAwesomeIcons.chevronDown, size: 16);
  }
}
