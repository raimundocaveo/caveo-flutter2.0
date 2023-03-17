import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';

abstract class DocumentItemViewModelProtocol {
  String get title;
  String get iconPath;

  void didTapItem();
  void didTapActions();
  void onSelectedPopupMenu(int value);
}

class DocumentItemView extends StatelessWidget {
  final DocumentItemViewModelProtocol viewModel;

  const DocumentItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return ListTile(
      minLeadingWidth: 20,
      onTap: viewModel.didTapItem,
      contentPadding: const EdgeInsets.symmetric(horizontal: 26),
      trailing: PopupMenuButton(
        position: PopupMenuPosition.under,
        onSelected: viewModel.onSelectedPopupMenu,
        itemBuilder: (_) {
          return [
            // PopupMenuItem(
            //   value: Constants.firstItem,
            //   child: Row(
            //     children: [
            //       const Icon(
            //         FontAwesomeIcons.paperPlane,
            //         color: ApplicationColors.baseBlue02,
            //       ),
            //       const SizedBox(width: 12),
            //       Text('Compartilhar', style: ApplicationTypography.poppinsMedium(14, ApplicationColors.baseBlue02)),
            //     ],
            //   ),
            // ),
            PopupMenuItem(
              value: Constants.secondItem,
              child: Row(
                children: [
                  const Icon(
                    FontAwesomeIcons.trashCan,
                    color: ApplicationColors.lightRed,
                  ),
                  const SizedBox(width: 12),
                  Text(l10n.deleteLabel, style: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightRed)),
                ],
              ),
            ),
          ];
        },
      ),
      leading: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [SvgPicture.asset(viewModel.iconPath)],
      ),
      title: Text(
        viewModel.title,
        style: ApplicationTypography.poppinsRegular(
          14,
          ApplicationColors.grey,
        ),
      ),
    );
  }
}
