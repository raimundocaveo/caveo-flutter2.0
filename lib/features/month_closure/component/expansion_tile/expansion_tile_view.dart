import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../../../support/utils/localize.dart';
import '../../models/expansion_item.dart';

abstract class ExpansionTileViewModelProtocol with ChangeNotifier {
  bool get isExpanded;
  Color get amountColor;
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
            title: _titleExpansionWidget(),
            trailing: _trailingExpansionTileWidget(),
            children: _extractReview(),
          );
        },
      ),
    );
  }

  Widget _titleExpansionWidget() {
    return Row(
      children: [
        const SizedBox(width: 8),
        Text(
          title,
          style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.darkGray),
        ),
        const SizedBox(width: 8),
        _iconExpansionTileWidget(),
      ],
    );
  }

  Widget _trailingExpansionTileWidget() {
    return Text(
      amount,
      style: ApplicationTypography.poppinsSemiBold(16, viewModel.amountColor),
    );
  }

  List<ListTile> _extractReview() {
    return viewModel.items.map(
      (item) {
        return ListTile(
          leading: SvgPicture.asset(item.iconPath),
          title: Text(
            item.typeDecription(Localize.instance.l10n),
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

  Widget _iconExpansionTileWidget() {
    if (viewModel.isExpanded) return const Icon(FontAwesomeIcons.chevronUp, size: 16);

    return const Icon(FontAwesomeIcons.chevronDown, size: 16);
  }
}
