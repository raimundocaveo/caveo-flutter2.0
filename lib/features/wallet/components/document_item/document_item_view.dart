import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';

abstract class DocumentItemViewModelProtocol {
  String get title;
  String get iconPath;
  bool get hasPopupMenuButton;

  void didTapItem();
  void didTapActions();
  void onSelectedPopupMenu(int value);
}

class DocumentItemView extends StatelessWidget {
  final DocumentItemViewModelProtocol viewModel;

  const DocumentItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minLeadingWidth: 20,
      onTap: viewModel.didTapItem,
      contentPadding: const EdgeInsets.symmetric(horizontal: 26),
      trailing: _popUpMenuButtonWidget(),
      leading: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [SvgPicture.asset(viewModel.iconPath)],
      ),
      title: Text(
        viewModel.title,
        style: AppFonts.golosTextRegular(
          14,
          AppColors.grey,
        ),
      ),
    );
  }

  Widget _popUpMenuButtonWidget() {
    if (!viewModel.hasPopupMenuButton) return const SizedBox.shrink();

    return PopupMenuButton(
      position: PopupMenuPosition.under,
      onSelected: viewModel.onSelectedPopupMenu,
      itemBuilder: (_) {
        return [
          PopupMenuItem(
            value: Constants.secondItem,
            child: Row(
              children: [
                const Icon(
                  FontAwesomeIcons.trashCan,
                  color: ApplicationColors.lightRed,
                ),
                const SizedBox(width: 12),
                Text(
                  Localize.instance.l10n.deleteLabel,
                  style: AppFonts.golosTextMedium(14, ApplicationColors.lightRed),
                ),
              ],
            ),
          ),
        ];
      },
    );
  }
}
