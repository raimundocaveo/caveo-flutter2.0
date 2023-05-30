import 'package:flutter/material.dart';

import '../../../../shared/components/card_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class ClientItemViewModelProtocol {
  String get abbreviationName;
  String get clientName;
  String get clientDocument;

  void didTapClient();
}

class ClientItemView extends StatelessWidget {
  final ClientItemViewModelProtocol viewModel;

  const ClientItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return CardButton(
      icon: Text(
        viewModel.abbreviationName,
        style: AppFonts.golosTextSemiBold(14, AppColors.blueHight),
      ),
      labelText: viewModel.clientName,
      subtitleText: viewModel.clientDocument,
      onPressed: viewModel.didTapClient,
    );
  }
}
