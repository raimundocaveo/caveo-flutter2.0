import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../models/expansion_item.dart';

abstract class ExpansionTileViewModelProtocol with ChangeNotifier {
  bool get isSelected;
  bool get isExpanded;
  List<ExpansionItem> get items;
  Color get amountColor;

  int didUpdateSelection(bool? isSelected);
  void onExpansionChanged(bool? isExpanded);
}

class ExpansionTileView<ViewModel extends ExpansionTileViewModelProtocol> extends StatelessWidget {
  final String title;
  final String amount;
  final ViewModel viewModel;
  final void Function(int id) onTap;

  const ExpansionTileView({
    super.key,
    required this.onTap,
    required this.title,
    required this.amount,
    required this.viewModel,
  });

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
            title: Row(
              children: [
                Checkbox(
                  activeColor: ApplicationColors.baseBlue01,
                  value: viewModel.isSelected,
                  onChanged: _didUpdateSelection,
                ),
                Text(
                  title,
                  style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.darkGray),
                ),
                const SizedBox(width: 8),
                _iconExpansionTileWidget(),
              ],
            ),
            trailing: _trailingExpansionTileWidget(),
            children: _extractReview(),
          );
        },
      ),
    );
  }

  Widget _trailingExpansionTileWidget() {
    if (viewModel.isExpanded) return const SizedBox.shrink();

    return Text(
      amount,
      style: ApplicationTypography.poppinsSemiBold(16, viewModel.amountColor),
    );
  }

  List<ListTile> _extractReview() {
    return viewModel.items.map(
      (item) {
        return ListTile(
          leading: const Icon(FontAwesomeIcons.paypal),
          title: Text(
            item.type,
            style: ApplicationTypography.poppinsRegular(14, ApplicationColors.darkGray),
          ),
          trailing: Text(
            item.value.toMoney(),
            style: ApplicationTypography.poppinsRegular(14, ApplicationColors.darkGray),
          ),
        );
      },
    ).toList();
  }

  void _didUpdateSelection(bool? isSelected) {
    onTap(viewModel.didUpdateSelection(isSelected));
  }

  Widget _iconExpansionTileWidget() {
    if (viewModel.isExpanded) return const Icon(FontAwesomeIcons.chevronUp, size: 16);

    return const Icon(FontAwesomeIcons.chevronDown, size: 16);
  }
}
