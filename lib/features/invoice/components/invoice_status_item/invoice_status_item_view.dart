import 'package:flutter/material.dart';

import '../../../../support/extensions/widget_extension.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import '../../../../support/utils/svg_viewer.dart';

abstract class InvoiceStatusItemViewModelProtocol {
  String get invoiceStatus;
  String get invoiceMessage;

  IconData get statusIcon;
  Color get statusColor;
}

class InvoiceStatusItemView extends StatelessWidget {
  final bool isDuplicate;

  final InvoiceStatusItemViewModelProtocol viewModel;

  const InvoiceStatusItemView({
    super.key,
    this.isDuplicate = false,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      children: [
        const SizedBox(height: 68),
        _selectIconWidget(),
        Text(
          isDuplicate ? l10n.invoiceStatusCopyInvoiceLabel : viewModel.invoiceStatus,
          style: AppFonts.golosTextRegular(18, AppColors.darkGrey04),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            viewModel.invoiceMessage,
            style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
          ).visibility(!isDuplicate),
        ),
      ],
    );
  }

  Widget _selectIconWidget() {
    if (isDuplicate) return const SvgViewer(assetPath: Constants.icClonePath);

    return Stack(
      alignment: Alignment.center,
      children: [
        const Icon(
          Icons.circle,
          size: 62,
          color: AppColors.white,
        ),
        Icon(
          size: 44,
          viewModel.statusIcon,
          color: viewModel.statusColor,
        ),
      ],
    );
  }
}
