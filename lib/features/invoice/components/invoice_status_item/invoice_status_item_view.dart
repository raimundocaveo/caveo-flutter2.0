import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class InvoiceStatusItemViewModelProtocol {
  String get invoiceStatus;
  String get invoiceMessage;

  IconData get statusIcon;
  Color get statusColor;
}

class InvoiceStatusItemView extends StatelessWidget {
  final InvoiceStatusItemViewModelProtocol viewModel;

  const InvoiceStatusItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 68),
        Stack(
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
        ),
        Text(
          viewModel.invoiceStatus,
          style: AppFonts.golosTextRegular(18, AppColors.darkGrey04),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            viewModel.invoiceMessage,
            style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
          ),
        ),
      ],
    );
  }
}
