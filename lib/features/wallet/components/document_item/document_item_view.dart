import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';

abstract class DocumentItemViewModelProtocol {
  String get title;
  String get iconPath;

  void didTapItem();
  void didTapActions();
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
      trailing: IconButton(
        onPressed: viewModel.didTapActions,
        icon: const Icon(Icons.more_vert),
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
